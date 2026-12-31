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
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.builtin*)

(*jclass GD0BuiltIn0GDNodes extends Object*)
TYPE
  GD0BuiltIn0GDNodes* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_gameGlobalsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_gdObjectsFactory*: Object
    f_globals*: Object
    f_imageResources*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>*: Object
    f_NODE_17722*: Object
    f_NODE_17773*: Object
    f_NODE_17801*: Object
    f_NODE_17831*: Object
    f_NODE_17910*: Object
    f_NODE_18211*: Object
    f_NODE_18241*: Object
    f_NODE_18301*: Object
    f_NODE_18551*: Object
    f_NODE_18610*: Object
    f_NODE_18701*: Object
    f_NODE_18711*: Object
    f_NODE_18770*: Object
    f_NODE_18890*: Object
    f_NODE_18970*: Object
    f_NODE_19072*: Object
    f_NODE_19652*: Object
    f_NODE_19743*: Object
    f_NODE_19810*: Object
    f_NODE_19883*: Object
    f_NODE_20030*: Object
    f_NODE_20121*: Object
    f_NODE_20144*: Object
    f_NODE_20354*: Object
    f_NODE_20432*: Object
    f_NODE_20520*: Object
    f_NODE_20543*: Object
    f_NODE_20603*: Object
    f_NODE_20722*: Object
    f_NODE_20744*: Object
    f_NODE_20991*: Object
    f_NODE_21014*: Object
    f_NODE_21072*: Object
    f_NODE_21142*: Object
    f_NODE_21172*: Object
    f_NODE_21241*: Object
  END
VAR
  GD0BuiltIn0GDNodes__sinit: BOOLEAN
  GD0BuiltIn0GDNodes__sv_instance*: Object
PROCEDURE GD0BuiltIn0GDNodes__sget_instance*(): Object; BEGIN GD0BuiltIn0GDNodes__clinit(); RETURN GD0BuiltIn0GDNodes__sv_instance END GD0BuiltIn0GDNodes__sget_instance;
PROCEDURE GD0BuiltIn0GDNodes__sset_instance*(v: Object): Object; BEGIN GD0BuiltIn0GDNodes__clinit(); GD0BuiltIn0GDNodes__sv_instance := v; RETURN v END GD0BuiltIn0GDNodes__sset_instance;
PROCEDURE GD0BuiltIn0GDNodes__clinit*();
BEGIN
    IF GD0BuiltIn0GDNodes__sinit THEN RETURN END
    GD0BuiltIn0GDNodes__sinit := TRUE
    Object__clinit()
    GD0BuiltIn0GDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0BuiltIn0GDNodes__clinit;
PROCEDURE GD0BuiltIn0GDNodes__initFields*(this: GD0BuiltIn0GDNodes);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_17722 := GD17722GDNode__new_1__hO(this)
    this.f_NODE_17773 := GD17773GDNode__new_1__hO(this)
    this.f_NODE_17801 := GD17801GDNode__new_1__hO(this)
    this.f_NODE_17831 := GD17831GDNode__new_1__hO(this)
    this.f_NODE_17910 := GD17910GDNode__new_1__hO(this)
    this.f_NODE_18211 := GD18211GDNode__new_1__hO(this)
    this.f_NODE_18241 := GD18241GDNode__new_1__hO(this)
    this.f_NODE_18301 := GD18301GDNode__new_1__hO(this)
    this.f_NODE_18551 := GD18551GDNode__new_1__hO(this)
    this.f_NODE_18610 := GD18610GDNode__new_1__hO(this)
    this.f_NODE_18701 := GD18701GDNode__new_1__hO(this)
    this.f_NODE_18711 := GD18711GDNode__new_1__hO(this)
    this.f_NODE_18770 := GD18770GDNode__new_1__hO(this)
    this.f_NODE_18890 := GD18890GDNode__new_1__hO(this)
    this.f_NODE_18970 := GD18970GDNode__new_1__hO(this)
    this.f_NODE_19072 := GD19072GDNode__new_1__hO(this)
    this.f_NODE_19652 := GD19652GDNode__new_1__hO(this)
    this.f_NODE_19743 := GD19743GDNode__new_1__hO(this)
    this.f_NODE_19810 := GD19810GDNode__new_1__hO(this)
    this.f_NODE_19883 := GD19883GDNode__new_1__hO(this)
    this.f_NODE_20030 := GD20030GDNode__new_1__hO(this)
    this.f_NODE_20121 := GD20121GDNode__new_1__hO(this)
    this.f_NODE_20144 := GD20144GDNode__new_1__hO(this)
    this.f_NODE_20354 := GD20354GDNode__new_1__hO(this)
    this.f_NODE_20432 := GD20432GDNode__new_1__hO(this)
    this.f_NODE_20520 := GD20520GDNode__new_1__hO(this)
    this.f_NODE_20543 := GD20543GDNode__new_1__hO(this)
    this.f_NODE_20603 := GD20603GDNode__new_1__hO(this)
    this.f_NODE_20722 := GD20722GDNode__new_1__hO(this)
    this.f_NODE_20744 := GD20744GDNode__new_1__hO(this)
    this.f_NODE_20991 := GD20991GDNode__new_1__hO(this)
    this.f_NODE_21014 := GD21014GDNode__new_1__hO(this)
    this.f_NODE_21072 := GD21072GDNode__new_1__hO(this)
    this.f_NODE_21142 := GD21142GDNode__new_1__hO(this)
    this.f_NODE_21172 := GD21172GDNode__new_1__hO(this)
    this.f_NODE_21241 := GD21241GDNode__new_1__hO(this)
END GD0BuiltIn0GDNodes__initFields;
PROCEDURE GD0BuiltIn0GDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0BuiltIn0GDNodes__clinit()
        IF (GD0BuiltIn0GDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0BuiltIn0GDNodes__sget_instance() := GD0BuiltIn0GDNodes__new_0__h()
        END
        RETURN jcast_GD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__sget_instance())
    RETURN NIL
END GD0BuiltIn0GDNodes__s_getInstance_0__p;
PROCEDURE GD0BuiltIn0GDNodes__init_0__p*(this: GD0BuiltIn0GDNodes);
BEGIN
    Object__init_0__h(this)
    GD0BuiltIn0GDNodes__initFields(this)
END GD0BuiltIn0GDNodes__init_0__p;
PROCEDURE GD0BuiltIn0GDNodes__new_0__p*(): Object;
  VAR this: GD0BuiltIn0GDNodes
BEGIN
    GD0BuiltIn0GDNodes__clinit()
    NEW(this)
    GD0BuiltIn0GDNodes__init_0__p(this)
    RETURN this
END GD0BuiltIn0GDNodes__new_0__p;

(*jclass GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> := jr_str("Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17091"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__new_1__pO;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> := jr_str("Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17114"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__new_1__pO;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17688__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17831__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17956__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18127__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17688__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17831__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17956__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18127__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17688__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17831__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17956__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18127__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17688__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17831__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17956__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18127__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17688__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17831__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17956__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18127__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    this.f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> := jr_str("Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
END GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17461"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__new_1__pO;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_RightGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_RightGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 11, l_RightGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> := jr_str("Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
END GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17551"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__new_1__pO;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_ShipGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_ShipGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 7, l_ShipGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>
(*jclass GD17722GDNode extends GDNode*)
(*jouter GD17722GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD17722GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17722GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_17722*: Object
  END
VAR
  GD17722GDNode__sinit: BOOLEAN
PROCEDURE GD17722GDNode__clinit*();
BEGIN
    IF GD17722GDNode__sinit THEN RETURN END
    GD17722GDNode__sinit := TRUE
    GDNode__clinit()
END GD17722GDNode__clinit;
PROCEDURE GD17722GDNode__initFields*(this: GD17722GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_17722 := jr_str("Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
END GD17722GDNode__initFields;
PROCEDURE GD17722GDNode__init_1__pO*(this: GD17722GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17722GDNode := l_jouter
            GDNode__init_1__hI(this, 17722)
            GD17722GDNode__initFields(this)
END GD17722GDNode__init_1__pO;
PROCEDURE GD17722GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17722GDNode
BEGIN
    GD17722GDNode__clinit()
    NEW(this)
    GD17722GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17722GDNode__new_1__pO;
PROCEDURE (this: GD17722GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD17722GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD17722GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD17722GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD17722GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17722GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD17722GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD17722GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD17722GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD17722GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD17722GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD17722GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_BackgroundGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_BackgroundGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 8, l_BackgroundGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17727__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17748__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD17773GDNode extends GDNode*)
(*jouter GD17773GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD17773GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17773GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_17773*: Object
  END
VAR
  GD17773GDNode__sinit: BOOLEAN
PROCEDURE GD17773GDNode__clinit*();
BEGIN
    IF GD17773GDNode__sinit THEN RETURN END
    GD17773GDNode__sinit := TRUE
    GDNode__clinit()
END GD17773GDNode__clinit;
PROCEDURE GD17773GDNode__initFields*(this: GD17773GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_17773 := jr_str("Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
END GD17773GDNode__initFields;
PROCEDURE GD17773GDNode__init_1__pO*(this: GD17773GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17773GDNode := l_jouter
            GDNode__init_1__hI(this, 17773)
            GD17773GDNode__initFields(this)
END GD17773GDNode__init_1__pO;
PROCEDURE GD17773GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17773GDNode
BEGIN
    GD17773GDNode__clinit()
    NEW(this)
    GD17773GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17773GDNode__new_1__pO;
PROCEDURE (this: GD17773GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD17773GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD17773GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD17773GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD17773GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17773GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD17773GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD17773GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD17773GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD17773GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD17773GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD17773GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_BaseGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_BaseGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 19, l_BaseGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17778__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD17801GDNode extends GDNode*)
(*jouter GD17801GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD17801GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17801GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD17801GDNode__sinit: BOOLEAN
PROCEDURE GD17801GDNode__clinit*();
BEGIN
    IF GD17801GDNode__sinit THEN RETURN END
    GD17801GDNode__sinit := TRUE
    GDNode__clinit()
END GD17801GDNode__clinit;
PROCEDURE GD17801GDNode__initFields*(this: GD17801GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD17801GDNode__initFields;
PROCEDURE GD17801GDNode__init_1__pO*(this: GD17801GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17801GDNode := l_jouter
            GDNode__init_1__hI(this, 17801)
            GD17801GDNode__initFields(this)
END GD17801GDNode__init_1__pO;
PROCEDURE GD17801GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17801GDNode
BEGIN
    GD17801GDNode__clinit()
    NEW(this)
    GD17801GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17801GDNode__new_1__pO;

(*jclass GD17831GDNode extends GDNode*)
(*jouter GD17831GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD17831GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17831GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_17831*: Object
  END
VAR
  GD17831GDNode__sinit: BOOLEAN
PROCEDURE GD17831GDNode__clinit*();
BEGIN
    IF GD17831GDNode__sinit THEN RETURN END
    GD17831GDNode__sinit := TRUE
    GDNode__clinit()
END GD17831GDNode__clinit;
PROCEDURE GD17831GDNode__initFields*(this: GD17831GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_17831 := jr_str("Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD17831GDNode__initFields;
PROCEDURE GD17831GDNode__init_1__pO*(this: GD17831GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17831GDNode := l_jouter
            GDNode__init_1__hI(this, 17831)
            GD17831GDNode__initFields(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>END GD17831GDNode__init_1__pO;
PROCEDURE GD17831GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17831GDNode
BEGIN
    GD17831GDNode__clinit()
    NEW(this)
    GD17831GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17831GDNode__new_1__pO;
PROCEDURE (this: GD17831GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD17831GDNode__super_processStats_0__h(this)
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17859__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17910__cGDGameGlobals(this.f_gameGlobals)))
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD17831GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD17831GDNode__super_processStats_0__h(this)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17859__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17910__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD17831GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD17831GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17831GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17859__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17910__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD17831GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD17831GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17859__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17910__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD17831GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD17831GDNode__super_processReleasedStats_0__h(this)
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17859__cGDGameGlobals(this.f_gameGlobals)))
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17910__cGDGameGlobals(this.f_gameGlobals)))
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD17910GDNode extends GDNode*)
(*jouter GD17910GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD17910GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17910GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_17910*: Object
  END
VAR
  GD17910GDNode__sinit: BOOLEAN
PROCEDURE GD17910GDNode__clinit*();
BEGIN
    IF GD17910GDNode__sinit THEN RETURN END
    GD17910GDNode__sinit := TRUE
    GDNode__clinit()
END GD17910GDNode__clinit;
PROCEDURE GD17910GDNode__initFields*(this: GD17910GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_17910 := jr_str("Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
END GD17910GDNode__initFields;
PROCEDURE GD17910GDNode__init_1__pO*(this: GD17910GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17910GDNode := l_jouter
            GDNode__init_1__hI(this, 17910)
            GD17910GDNode__initFields(this)
END GD17910GDNode__init_1__pO;
PROCEDURE GD17910GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17910GDNode
BEGIN
    GD17910GDNode__clinit()
    NEW(this)
    GD17910GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17910GDNode__new_1__pO;
PROCEDURE (this: GD17910GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD17910GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD17910GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD17910GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD17910GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17910GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD17910GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD17910GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD17910GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD17910GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD17910GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD17910GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_BaseGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_BaseGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 19, l_BaseGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17915__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17933__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD18211GDNode extends GDNode*)
(*jouter GD18211GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18211GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18211GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD18211GDNode__sinit: BOOLEAN
PROCEDURE GD18211GDNode__clinit*();
BEGIN
    IF GD18211GDNode__sinit THEN RETURN END
    GD18211GDNode__sinit := TRUE
    GDNode__clinit()
END GD18211GDNode__clinit;
PROCEDURE GD18211GDNode__initFields*(this: GD18211GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD18211GDNode__initFields;
PROCEDURE GD18211GDNode__init_1__pO*(this: GD18211GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18211GDNode := l_jouter
            GDNode__init_1__hI(this, 18211)
            GD18211GDNode__initFields(this)
END GD18211GDNode__init_1__pO;
PROCEDURE GD18211GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18211GDNode
BEGIN
    GD18211GDNode__clinit()
    NEW(this)
    GD18211GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18211GDNode__new_1__pO;

(*jclass GD18241GDNode extends GDNode*)
(*jouter GD18241GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18241GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18241GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18241*: Object
  END
VAR
  GD18241GDNode__sinit: BOOLEAN
PROCEDURE GD18241GDNode__clinit*();
BEGIN
    IF GD18241GDNode__sinit THEN RETURN END
    GD18241GDNode__sinit := TRUE
    GDNode__clinit()
END GD18241GDNode__clinit;
PROCEDURE GD18241GDNode__initFields*(this: GD18241GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    this.f_EVENT_AS_STRING_18241 := jr_str("Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD18241GDNode__initFields;
PROCEDURE GD18241GDNode__init_1__pO*(this: GD18241GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18241GDNode := l_jouter
            GDNode__init_1__hI(this, 18241)
            GD18241GDNode__initFields(this)
END GD18241GDNode__init_1__pO;
PROCEDURE GD18241GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18241GDNode
BEGIN
    GD18241GDNode__clinit()
    NEW(this)
    GD18241GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18241GDNode__new_1__pO;
PROCEDURE (this: GD18241GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18241GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18246__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18264__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18282__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18241GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18241GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18246__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18264__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18282__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18241GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18241GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18241GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18246__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18264__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18282__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18241GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18241GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18246__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18264__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18282__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18241GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18241GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18246__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18264__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18282__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18301GDNode extends GDNode*)
(*jouter GD18301GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18301GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18301GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18301*: Object
  END
VAR
  GD18301GDNode__sinit: BOOLEAN
PROCEDURE GD18301GDNode__clinit*();
BEGIN
    IF GD18301GDNode__sinit THEN RETURN END
    GD18301GDNode__sinit := TRUE
    GDNode__clinit()
END GD18301GDNode__clinit;
PROCEDURE GD18301GDNode__initFields*(this: GD18301GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18301 := jr_str("Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD18301GDNode__initFields;
PROCEDURE GD18301GDNode__init_1__pO*(this: GD18301GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18301GDNode := l_jouter
            GDNode__init_1__hI(this, 18301)
            GD18301GDNode__initFields(this)
END GD18301GDNode__init_1__pO;
PROCEDURE GD18301GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18301GDNode
BEGIN
    GD18301GDNode__clinit()
    NEW(this)
    GD18301GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18301GDNode__new_1__pO;
PROCEDURE (this: GD18301GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18301GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18306__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18324__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18338__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18350__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18362__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18301GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18301GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18306__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18324__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18338__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18350__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18362__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18301GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18301GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18301GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18306__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18324__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18338__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18350__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18362__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18301GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18301GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18306__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18324__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18338__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18350__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18362__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18301GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18301GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18306__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18324__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18338__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18350__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18362__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18551GDNode extends GDNode*)
(*jouter GD18551GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18551GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18551GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18551*: Object
  END
VAR
  GD18551GDNode__sinit: BOOLEAN
PROCEDURE GD18551GDNode__clinit*();
BEGIN
    IF GD18551GDNode__sinit THEN RETURN END
    GD18551GDNode__sinit := TRUE
    GDNode__clinit()
END GD18551GDNode__clinit;
PROCEDURE GD18551GDNode__initFields*(this: GD18551GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18551 := jr_str("Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
END GD18551GDNode__initFields;
PROCEDURE GD18551GDNode__init_1__pO*(this: GD18551GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18551GDNode := l_jouter
            GDNode__init_1__hI(this, 18551)
            GD18551GDNode__initFields(this)
END GD18551GDNode__init_1__pO;
PROCEDURE GD18551GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18551GDNode
BEGIN
    GD18551GDNode__clinit()
    NEW(this)
    GD18551GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18551GDNode__new_1__pO;
PROCEDURE (this: GD18551GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD18551GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_Invader2GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD18551GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD18551GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18551GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18551GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD18551GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18551GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD18551GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_Invader2GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD18551GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD18551GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD18551GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_Invader2GDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_Invader2GDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 5, l_Invader2GDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18574__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18592__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18610__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18701__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD18610GDNode extends GDNode*)
(*jouter GD18610GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18610GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18610GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18610*: Object
  END
VAR
  GD18610GDNode__sinit: BOOLEAN
PROCEDURE GD18610GDNode__clinit*();
BEGIN
    IF GD18610GDNode__sinit THEN RETURN END
    GD18610GDNode__sinit := TRUE
    GDNode__clinit()
END GD18610GDNode__clinit;
PROCEDURE GD18610GDNode__initFields*(this: GD18610GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18610 := jr_str("Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
END GD18610GDNode__initFields;
PROCEDURE GD18610GDNode__init_1__pO*(this: GD18610GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18610GDNode := l_jouter
            GDNode__init_1__hI(this, 18610)
            GD18610GDNode__initFields(this)
END GD18610GDNode__init_1__pO;
PROCEDURE GD18610GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18610GDNode
BEGIN
    GD18610GDNode__clinit()
    NEW(this)
    GD18610GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18610GDNode__new_1__pO;
PROCEDURE (this: GD18610GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18610GDNode__super_processStats_0__h(this)
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18615__cGDGameGlobals(this.f_gameGlobals)))
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18610GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18610GDNode__super_processStats_0__h(this)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18615__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18610GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18610GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18610GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18615__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18610GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18610GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18615__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18610GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18610GDNode__super_processReleasedStats_0__h(this)
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18615__cGDGameGlobals(this.f_gameGlobals)))
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18701GDNode extends GDNode*)
(*jouter GD18701GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18701GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18701GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18701*: Object
  END
VAR
  GD18701GDNode__sinit: BOOLEAN
PROCEDURE GD18701GDNode__clinit*();
BEGIN
    IF GD18701GDNode__sinit THEN RETURN END
    GD18701GDNode__sinit := TRUE
    GDNode__clinit()
END GD18701GDNode__clinit;
PROCEDURE GD18701GDNode__initFields*(this: GD18701GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18701 := jr_str("Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
END GD18701GDNode__initFields;
PROCEDURE GD18701GDNode__init_1__pO*(this: GD18701GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18701GDNode := l_jouter
            GDNode__init_1__hI(this, 18701)
            GD18701GDNode__initFields(this)
END GD18701GDNode__init_1__pO;
PROCEDURE GD18701GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18701GDNode
BEGIN
    GD18701GDNode__clinit()
    NEW(this)
    GD18701GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18701GDNode__new_1__pO;
PROCEDURE (this: GD18701GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18701GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18701GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18701GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18701GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18701GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18701GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18701GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18701GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18701GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18701GDNode__super_processReleasedStats_0__h(this)
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18711GDNode extends GDNode*)
(*jouter GD18711GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18711GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18711GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18711*: Object
  END
VAR
  GD18711GDNode__sinit: BOOLEAN
PROCEDURE GD18711GDNode__clinit*();
BEGIN
    IF GD18711GDNode__sinit THEN RETURN END
    GD18711GDNode__sinit := TRUE
    GDNode__clinit()
END GD18711GDNode__clinit;
PROCEDURE GD18711GDNode__initFields*(this: GD18711GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18711 := jr_str("Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
END GD18711GDNode__initFields;
PROCEDURE GD18711GDNode__init_1__pO*(this: GD18711GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18711GDNode := l_jouter
            GDNode__init_1__hI(this, 18711)
            GD18711GDNode__initFields(this)
END GD18711GDNode__init_1__pO;
PROCEDURE GD18711GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18711GDNode
BEGIN
    GD18711GDNode__clinit()
    NEW(this)
    GD18711GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18711GDNode__new_1__pO;
PROCEDURE (this: GD18711GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD18711GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_Invader3GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD18711GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD18711GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18711GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18711GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD18711GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18711GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD18711GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_Invader3GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD18711GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD18711GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD18711GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_Invader3GDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_Invader3GDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 6, l_Invader3GDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18716__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18734__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18752__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18770__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD18770GDNode extends GDNode*)
(*jouter GD18770GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18770GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18770GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18770*: Object
  END
VAR
  GD18770GDNode__sinit: BOOLEAN
PROCEDURE GD18770GDNode__clinit*();
BEGIN
    IF GD18770GDNode__sinit THEN RETURN END
    GD18770GDNode__sinit := TRUE
    GDNode__clinit()
END GD18770GDNode__clinit;
PROCEDURE GD18770GDNode__initFields*(this: GD18770GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18770 := jr_str("Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
END GD18770GDNode__initFields;
PROCEDURE GD18770GDNode__init_1__pO*(this: GD18770GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18770GDNode := l_jouter
            GDNode__init_1__hI(this, 18770)
            GD18770GDNode__initFields(this)
END GD18770GDNode__init_1__pO;
PROCEDURE GD18770GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18770GDNode
BEGIN
    GD18770GDNode__clinit()
    NEW(this)
    GD18770GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18770GDNode__new_1__pO;
PROCEDURE (this: GD18770GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18770GDNode__super_processStats_0__h(this)
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18775__cGDGameGlobals(this.f_gameGlobals)))
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18770GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18770GDNode__super_processStats_0__h(this)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18775__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18770GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18770GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18770GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18775__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18770GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18770GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18775__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18770GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18770GDNode__super_processReleasedStats_0__h(this)
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18775__cGDGameGlobals(this.f_gameGlobals)))
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18890GDNode extends GDNode*)
(*jouter GD18890GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18890GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18890GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18890*: Object
  END
VAR
  GD18890GDNode__sinit: BOOLEAN
PROCEDURE GD18890GDNode__clinit*();
BEGIN
    IF GD18890GDNode__sinit THEN RETURN END
    GD18890GDNode__sinit := TRUE
    GDNode__clinit()
END GD18890GDNode__clinit;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>PROCEDURE GD18890GDNode__initFields*(this: GD18890GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18890 := jr_str("Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD18890GDNode__initFields;
PROCEDURE GD18890GDNode__init_1__pO*(this: GD18890GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18890GDNode := l_jouter
            GDNode__init_1__hI(this, 18890)
            GD18890GDNode__initFields(this)
END GD18890GDNode__init_1__pO;
PROCEDURE GD18890GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18890GDNode
BEGIN
    GD18890GDNode__clinit()
    NEW(this)
    GD18890GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18890GDNode__new_1__pO;
PROCEDURE (this: GD18890GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18890GDNode__super_processStats_0__h(this)
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18895__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18909__cGDGameGlobals(this.f_gameGlobals)))
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18890GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18890GDNode__super_processStats_0__h(this)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18895__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18909__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18890GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18890GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18890GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18895__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18909__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18890GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18890GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18895__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18909__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18890GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18890GDNode__super_processReleasedStats_0__h(this)
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18895__cGDGameGlobals(this.f_gameGlobals)))
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18909__cGDGameGlobals(this.f_gameGlobals)))
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18970GDNode extends GDNode*)
(*jouter GD18970GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18970GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18970GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18970*: Object
  END
VAR
  GD18970GDNode__sinit: BOOLEAN
PROCEDURE GD18970GDNode__clinit*();
BEGIN
    IF GD18970GDNode__sinit THEN RETURN END
    GD18970GDNode__sinit := TRUE
    GDNode__clinit()
END GD18970GDNode__clinit;
PROCEDURE GD18970GDNode__initFields*(this: GD18970GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18970 := jr_str("Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
END GD18970GDNode__initFields;
PROCEDURE GD18970GDNode__init_1__pO*(this: GD18970GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18970GDNode := l_jouter
            GDNode__init_1__hI(this, 18970)
            GD18970GDNode__initFields(this)
END GD18970GDNode__init_1__pO;
PROCEDURE GD18970GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18970GDNode
BEGIN
    GD18970GDNode__clinit()
    NEW(this)
    GD18970GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18970GDNode__new_1__pO;
PROCEDURE (this: GD18970GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18970GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18975__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18993__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19011__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19029__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18970GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18970GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18975__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18993__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19011__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19029__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18970GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18970GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18970GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18975__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18993__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19011__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19029__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18970GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18970GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18975__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18993__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19011__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19029__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18970GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18970GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18975__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18993__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19011__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19029__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19072GDNode extends GDNode*)
(*jouter GD19072GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD19072GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19072GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19072*: Object
  END
VAR
  GD19072GDNode__sinit: BOOLEAN
PROCEDURE GD19072GDNode__clinit*();
BEGIN
    IF GD19072GDNode__sinit THEN RETURN END
    GD19072GDNode__sinit := TRUE
    GDNode__clinit()
END GD19072GDNode__clinit;
PROCEDURE GD19072GDNode__initFields*(this: GD19072GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19072 := jr_str("Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
END GD19072GDNode__initFields;
PROCEDURE GD19072GDNode__init_1__pO*(this: GD19072GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19072GDNode := l_jouter
            GDNode__init_1__hI(this, 19072)
            GD19072GDNode__initFields(this)
END GD19072GDNode__init_1__pO;
PROCEDURE GD19072GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19072GDNode
BEGIN
    GD19072GDNode__clinit()
    NEW(this)
    GD19072GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19072GDNode__new_1__pO;
PROCEDURE (this: GD19072GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19072GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19077__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19095__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19113__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19072GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19072GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19077__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19095__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19113__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19072GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19072GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19072GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19077__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19095__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19113__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19072GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19072GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19077__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19095__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19113__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19072GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19072GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19077__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19095__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19113__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19652GDNode extends GDNode*)
(*jouter GD19652GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD19652GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19652GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19652*: Object
  END
VAR
  GD19652GDNode__sinit: BOOLEAN
PROCEDURE GD19652GDNode__clinit*();
BEGIN
    IF GD19652GDNode__sinit THEN RETURN END
    GD19652GDNode__sinit := TRUE
    GDNode__clinit()
END GD19652GDNode__clinit;
PROCEDURE GD19652GDNode__initFields*(this: GD19652GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19652 := jr_str("Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD19652GDNode__initFields;
PROCEDURE GD19652GDNode__init_1__pO*(this: GD19652GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19652GDNode := l_jouter
            GDNode__init_1__hI(this, 19652)
            GD19652GDNode__initFields(this)
END GD19652GDNode__init_1__pO;
PROCEDURE GD19652GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19652GDNode
BEGIN
    GD19652GDNode__clinit()
    NEW(this)
    GD19652GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19652GDNode__new_1__pO;
PROCEDURE (this: GD19652GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19652GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19652GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19652GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19652GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19652GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19652GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19657__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19676__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19652GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19652GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19657__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19676__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19652GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19652GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19657__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19676__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19743GDNode extends GDNode*)
(*jouter GD19743GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD19743GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19743GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19743*: Object
  END
VAR
  GD19743GDNode__sinit: BOOLEAN
PROCEDURE GD19743GDNode__clinit*();
BEGIN
    IF GD19743GDNode__sinit THEN RETURN END
    GD19743GDNode__sinit := TRUE
    GDNode__clinit()
END GD19743GDNode__clinit;
PROCEDURE GD19743GDNode__initFields*(this: GD19743GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19743 := jr_str("Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
END GD19743GDNode__initFields;
PROCEDURE GD19743GDNode__init_1__pO*(this: GD19743GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19743GDNode := l_jouter
            GDNode__init_1__hI(this, 19743)
            GD19743GDNode__initFields(this)
END GD19743GDNode__init_1__pO;
PROCEDURE GD19743GDNode__new_1__pO*(l_jouter: Object): Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>  VAR this: GD19743GDNode
BEGIN
    GD19743GDNode__clinit()
    NEW(this)
    GD19743GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19743GDNode__new_1__pO;
PROCEDURE (this: GD19743GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19743GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19748__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19743GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19743GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19748__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19743GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19743GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19743GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19748__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19743GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19743GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19748__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19743GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19743GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19748__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19810GDNode extends GDNode*)
(*jouter GD19810GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD19810GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19810GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19810*: Object
  END
VAR
  GD19810GDNode__sinit: BOOLEAN
PROCEDURE GD19810GDNode__clinit*();
BEGIN
    IF GD19810GDNode__sinit THEN RETURN END
    GD19810GDNode__sinit := TRUE
    GDNode__clinit()
END GD19810GDNode__clinit;
PROCEDURE GD19810GDNode__initFields*(this: GD19810GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19810 := jr_str("Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
END GD19810GDNode__initFields;
PROCEDURE GD19810GDNode__init_1__pO*(this: GD19810GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19810GDNode := l_jouter
            GDNode__init_1__hI(this, 19810)
            GD19810GDNode__initFields(this)
END GD19810GDNode__init_1__pO;
PROCEDURE GD19810GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19810GDNode
BEGIN
    GD19810GDNode__clinit()
    NEW(this)
    GD19810GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19810GDNode__new_1__pO;
PROCEDURE (this: GD19810GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19810GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19815__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19855__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19810GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19810GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19815__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)))
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19855__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19810GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19810GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19810GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19815__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)))
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19855__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19810GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19810GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19815__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19855__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19810GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19810GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19815__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19855__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19883GDNode extends GDNode*)
(*jouter GD19883GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD19883GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19883GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19883*: Object
  END
VAR
  GD19883GDNode__sinit: BOOLEAN
PROCEDURE GD19883GDNode__clinit*();
BEGIN
    IF GD19883GDNode__sinit THEN RETURN END
    GD19883GDNode__sinit := TRUE
    GDNode__clinit()
END GD19883GDNode__clinit;
PROCEDURE GD19883GDNode__initFields*(this: GD19883GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    this.f_EVENT_AS_STRING_19883 := jr_str("Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD19883GDNode__initFields;
PROCEDURE GD19883GDNode__init_1__pO*(this: GD19883GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19883GDNode := l_jouter
            GDNode__init_1__hI(this, 19883)
            GD19883GDNode__initFields(this)
END GD19883GDNode__init_1__pO;
PROCEDURE GD19883GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19883GDNode
BEGIN
    GD19883GDNode__clinit()
    NEW(this)
    GD19883GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19883GDNode__new_1__pO;
PROCEDURE (this: GD19883GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19883GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19883GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19883GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19883GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19883GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19883GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19883GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19883GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19883GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19883GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20030GDNode extends GDNode*)
(*jouter GD20030GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20030GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20030GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20030*: Object
  END
VAR
  GD20030GDNode__sinit: BOOLEAN
PROCEDURE GD20030GDNode__clinit*();
BEGIN
    IF GD20030GDNode__sinit THEN RETURN END
    GD20030GDNode__sinit := TRUE
    GDNode__clinit()
END GD20030GDNode__clinit;
PROCEDURE GD20030GDNode__initFields*(this: GD20030GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20030 := jr_str("Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD20030GDNode__initFields;
PROCEDURE GD20030GDNode__init_1__pO*(this: GD20030GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20030GDNode := l_jouter
            GDNode__init_1__hI(this, 20030)
            GD20030GDNode__initFields(this)
END GD20030GDNode__init_1__pO;
PROCEDURE GD20030GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20030GDNode
BEGIN
    GD20030GDNode__clinit()
    NEW(this)
    GD20030GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20030GDNode__new_1__pO;
PROCEDURE (this: GD20030GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20030GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20030GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20030GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20030GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20030GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20030GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20035__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20049__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20030GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20030GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20035__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20049__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20030GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20030GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20035__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20049__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20121GDNode extends GDNode*)
(*jouter GD20121GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20121GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20121GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20121*: Object
  END
VAR
  GD20121GDNode__sinit: BOOLEAN
PROCEDURE GD20121GDNode__clinit*();
BEGIN
    IF GD20121GDNode__sinit THEN RETURN END
    GD20121GDNode__sinit := TRUE
    GDNode__clinit()
END GD20121GDNode__clinit;
PROCEDURE GD20121GDNode__initFields*(this: GD20121GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20121 := jr_str("Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD20121GDNode__initFields;
PROCEDURE GD20121GDNode__init_1__pO*(this: GD20121GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20121GDNode := l_jouter
            GDNode__init_1__hI(this, 20121)
            GD20121GDNode__initFields(this)
END GD20121GDNode__init_1__pO;
PROCEDURE GD20121GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20121GDNode
BEGIN
    GD20121GDNode__clinit()
    NEW(this)
    GD20121GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20121GDNode__new_1__pO;
PROCEDURE (this: GD20121GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20121GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20121GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20121GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20121GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20121GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20121GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20121GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20121GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20121GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20121GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20144GDNode extends GDNode*)
(*jouter GD20144GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20144GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20144GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20144*: Object
  END
VAR
  GD20144GDNode__sinit: BOOLEAN
PROCEDURE GD20144GDNode__clinit*();
BEGIN
    IF GD20144GDNode__sinit THEN RETURN END
    GD20144GDNode__sinit := TRUE
    GDNode__clinit()
END GD20144GDNode__clinit;
PROCEDURE GD20144GDNode__initFields*(this: GD20144GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20144 := jr_str("Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD20144GDNode__initFields;
PROCEDURE GD20144GDNode__init_1__pO*(this: GD20144GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20144GDNode := l_jouter
            GDNode__init_1__hI(this, 20144)
            GD20144GDNode__initFields(this)
END GD20144GDNode__init_1__pO;
PROCEDURE GD20144GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20144GDNode
BEGIN
    GD20144GDNode__clinit()
    NEW(this)
    GD20144GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20144GDNode__new_1__pO;
PROCEDURE (this: GD20144GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20144GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20149__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20168__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20182__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20196__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20232__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20144GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20144GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20149__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20168__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20182__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20196__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20232__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20144GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20144GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20144GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20149__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20168__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20182__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20196__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20232__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20144GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20144GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20149__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20168__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20182__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20196__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20232__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20144GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20144GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20149__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20168__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20182__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20196__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20232__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20354GDNode extends GDNode*)
(*jouter GD20354GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20354GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20354GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20354*: Object
  END
VAR
  GD20354GDNode__sinit: BOOLEAN
PROCEDURE GD20354GDNode__clinit*();
BEGIN
    IF GD20354GDNode__sinit THEN RETURN END
    GD20354GDNode__sinit := TRUE
    GDNode__clinit()
END GD20354GDNode__clinit;
PROCEDURE GD20354GDNode__initFields*(this: GD20354GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20354 := jr_str("Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD20354GDNode__initFields;
PROCEDURE GD20354GDNode__init_1__pO*(this: GD20354GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20354GDNode := l_jouter
            GDNode__init_1__hI(this, 20354)
            GD20354GDNode__initFields(this)
END GD20354GDNode__init_1__pO;
PROCEDURE GD20354GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20354GDNode
BEGIN
    GD20354GDNode__clinit()
    NEW(this)
    GD20354GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20354GDNode__new_1__pO;
PROCEDURE (this: GD20354GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20354GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20359__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20378__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20392__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20406__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20354GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20354GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20359__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20378__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20392__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20406__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20354GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20354GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20354GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20359__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20378__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20392__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20406__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20354GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20354GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20359__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20378__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20392__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20406__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20354GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20354GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20359__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20378__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20392__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20406__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20432GDNode extends GDNode*)
(*jouter GD20432GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20432GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20432GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20432*: Object
  END
VAR
  GD20432GDNode__sinit: BOOLEAN
PROCEDURE GD20432GDNode__clinit*();
BEGIN
    IF GD20432GDNode__sinit THEN RETURN END
    GD20432GDNode__sinit := TRUE
    GDNode__clinit()
END GD20432GDNode__clinit;
PROCEDURE GD20432GDNode__initFields*(this: GD20432GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20432 := jr_str("Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
END GD20432GDNode__initFields;
PROCEDURE GD20432GDNode__init_1__pO*(this: GD20432GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20432GDNode := l_jouter
            GDNode__init_1__hI(this, 20432)
            GD20432GDNode__initFields(this)
END GD20432GDNode__init_1__pO;
PROCEDURE GD20432GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20432GDNode
BEGIN
    GD20432GDNode__clinit()
    NEW(this)
    GD20432GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20432GDNode__new_1__pO;
PROCEDURE (this: GD20432GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD20432GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD20432GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD20432GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20432GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20432GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD20432GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20432GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD20432GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD20432GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD20432GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD20432GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_BulletGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_BulletGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 9, l_BulletGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20437__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20455__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD20520GDNode extends GDNode*)
(*jouter GD20520GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20520GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20520GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20520*: Object
  END
VAR
  GD20520GDNode__sinit: BOOLEAN
PROCEDURE GD20520GDNode__clinit*();
BEGIN
    IF GD20520GDNode__sinit THEN RETURN END
    GD20520GDNode__sinit := TRUE
    GDNode__clinit()
END GD20520GDNode__clinit;
PROCEDURE GD20520GDNode__initFields*(this: GD20520GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20520 := jr_str("Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
END GD20520GDNode__initFields;
PROCEDURE GD20520GDNode__init_1__pO*(this: GD20520GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20520GDNode := l_jouter
            GDNode__init_1__hI(this, 20520)
            GD20520GDNode__initFields(this)
END GD20520GDNode__init_1__pO;
PROCEDURE GD20520GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20520GDNode
BEGIN
    GD20520GDNode__clinit()
    NEW(this)
    GD20520GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20520GDNode__new_1__pO;
PROCEDURE (this: GD20520GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD20520GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD20520GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD20520GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20520GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20520GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD20520GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20520GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD20520GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD20520GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD20520GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD20520GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_BombGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_BombGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 16, l_BombGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20525__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20543__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD20543GDNode extends GDNode*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>(*jouter GD20543GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20543GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20543GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20543*: Object
  END
VAR
  GD20543GDNode__sinit: BOOLEAN
PROCEDURE GD20543GDNode__clinit*();
BEGIN
    IF GD20543GDNode__sinit THEN RETURN END
    GD20543GDNode__sinit := TRUE
    GDNode__clinit()
END GD20543GDNode__clinit;
PROCEDURE GD20543GDNode__initFields*(this: GD20543GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20543 := jr_str("Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD20543GDNode__initFields;
PROCEDURE GD20543GDNode__init_1__pO*(this: GD20543GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20543GDNode := l_jouter
            GDNode__init_1__hI(this, 20543)
            GD20543GDNode__initFields(this)
END GD20543GDNode__init_1__pO;
PROCEDURE GD20543GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20543GDNode
BEGIN
    GD20543GDNode__clinit()
    NEW(this)
    GD20543GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20543GDNode__new_1__pO;
PROCEDURE (this: GD20543GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20543GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20548__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20566__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20580__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20543GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20543GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20548__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20566__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20580__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20543GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20543GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20543GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20548__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20566__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20580__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20543GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20543GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20548__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20566__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20580__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20543GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20543GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20548__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20566__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20580__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20603GDNode extends GDNode*)
(*jouter GD20603GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20603GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20603GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20603*: Object
  END
VAR
  GD20603GDNode__sinit: BOOLEAN
PROCEDURE GD20603GDNode__clinit*();
BEGIN
    IF GD20603GDNode__sinit THEN RETURN END
    GD20603GDNode__sinit := TRUE
    GDNode__clinit()
END GD20603GDNode__clinit;
PROCEDURE GD20603GDNode__initFields*(this: GD20603GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20603 := jr_str("Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD20603GDNode__initFields;
PROCEDURE GD20603GDNode__init_1__pO*(this: GD20603GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20603GDNode := l_jouter
            GDNode__init_1__hI(this, 20603)
            GD20603GDNode__initFields(this)
END GD20603GDNode__init_1__pO;
PROCEDURE GD20603GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20603GDNode
BEGIN
    GD20603GDNode__clinit()
    NEW(this)
    GD20603GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20603GDNode__new_1__pO;
PROCEDURE (this: GD20603GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20603GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20608__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20627__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20641__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20655__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20673__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20603GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20603GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20608__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20627__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20641__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20655__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20673__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20603GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20603GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20603GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20608__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20627__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20641__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20655__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20673__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20603GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20603GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20608__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20627__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20641__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20655__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20673__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20603GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20603GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20608__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20627__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20641__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20655__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20673__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20722GDNode extends GDNode*)
(*jouter GD20722GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20722GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20722GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20722*: Object
  END
VAR
  GD20722GDNode__sinit: BOOLEAN
PROCEDURE GD20722GDNode__clinit*();
BEGIN
    IF GD20722GDNode__sinit THEN RETURN END
    GD20722GDNode__sinit := TRUE
    GDNode__clinit()
END GD20722GDNode__clinit;
PROCEDURE GD20722GDNode__initFields*(this: GD20722GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20722 := jr_str("Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD20722GDNode__initFields;
PROCEDURE GD20722GDNode__init_1__pO*(this: GD20722GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20722GDNode := l_jouter
            GDNode__init_1__hI(this, 20722)
            GD20722GDNode__initFields(this)
END GD20722GDNode__init_1__pO;
PROCEDURE GD20722GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20722GDNode
BEGIN
    GD20722GDNode__clinit()
    NEW(this)
    GD20722GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20722GDNode__new_1__pO;
PROCEDURE (this: GD20722GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20722GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20727__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20744__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20722GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20722GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20727__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20744__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20722GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20722GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20722GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20727__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20744__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20722GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20722GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20727__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20744__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20722GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20722GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20727__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20744__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20744GDNode extends GDNode*)
(*jouter GD20744GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20744GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20744GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20744*: Object
  END
VAR
  GD20744GDNode__sinit: BOOLEAN
PROCEDURE GD20744GDNode__clinit*();
BEGIN
    IF GD20744GDNode__sinit THEN RETURN END
    GD20744GDNode__sinit := TRUE
    GDNode__clinit()
END GD20744GDNode__clinit;
PROCEDURE GD20744GDNode__initFields*(this: GD20744GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20744 := jr_str("Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD20744GDNode__initFields;
PROCEDURE GD20744GDNode__init_1__pO*(this: GD20744GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20744GDNode := l_jouter
            GDNode__init_1__hI(this, 20744)
            GD20744GDNode__initFields(this)
END GD20744GDNode__init_1__pO;
PROCEDURE GD20744GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20744GDNode
BEGIN
    GD20744GDNode__clinit()
    NEW(this)
    GD20744GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20744GDNode__new_1__pO;
PROCEDURE (this: GD20744GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20744GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20749__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20789__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20744GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20744GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20749__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20789__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20744GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20744GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            GD20744GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20749__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20789__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20744GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20744GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20749__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20789__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20744GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20744GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20749__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20789__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20991GDNode extends GDNode*)
(*jouter GD20991GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20991GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20991GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20991*: Object
  END
VAR
  GD20991GDNode__sinit: BOOLEAN
PROCEDURE GD20991GDNode__clinit*();
BEGIN
    IF GD20991GDNode__sinit THEN RETURN END
    GD20991GDNode__sinit := TRUE
    GDNode__clinit()
END GD20991GDNode__clinit;
PROCEDURE GD20991GDNode__initFields*(this: GD20991GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20991 := jr_str("Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD20991GDNode__initFields;
PROCEDURE GD20991GDNode__init_1__pO*(this: GD20991GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20991GDNode := l_jouter
            GDNode__init_1__hI(this, 20991)
            GD20991GDNode__initFields(this)
END GD20991GDNode__init_1__pO;
PROCEDURE GD20991GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20991GDNode
BEGIN
    GD20991GDNode__clinit()
    NEW(this)
    GD20991GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20991GDNode__new_1__pO;
PROCEDURE (this: GD20991GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20991GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20991GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20991GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20991GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20991GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20991GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20991GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20991GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20991GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20991GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD21014GDNode extends GDNode*)
(*jouter GD21014GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21014GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD21014GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_21014*: Object
  END
VAR
  GD21014GDNode__sinit: BOOLEAN
PROCEDURE GD21014GDNode__clinit*();
BEGIN
    IF GD21014GDNode__sinit THEN RETURN END
    GD21014GDNode__sinit := TRUE
    GDNode__clinit()
END GD21014GDNode__clinit;
PROCEDURE GD21014GDNode__initFields*(this: GD21014GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_21014 := jr_str("Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD21014GDNode__initFields;
PROCEDURE GD21014GDNode__init_1__pO*(this: GD21014GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD21014GDNode := l_jouter
            GDNode__init_1__hI(this, 21014)
            GD21014GDNode__initFields(this)
END GD21014GDNode__init_1__pO;
PROCEDURE GD21014GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD21014GDNode
BEGIN
    GD21014GDNode__clinit()
    NEW(this)
    GD21014GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD21014GDNode__new_1__pO;
PROCEDURE (this: GD21014GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21014GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21019__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21037__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD21014GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD21014GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21019__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21037__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD21014GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD21014GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD21014GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21019__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21037__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD21014GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD21014GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21019__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21037__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD21014GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21014GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21019__cGDGameGlobals(this.f_gameGlobals))) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21037__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD21072GDNode extends GDNode*)
(*jouter GD21072GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21072GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD21072GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_21072*: Object
  END
VAR
  GD21072GDNode__sinit: BOOLEAN
PROCEDURE GD21072GDNode__clinit*();
BEGIN
    IF GD21072GDNode__sinit THEN RETURN END
    GD21072GDNode__sinit := TRUE
    GDNode__clinit()
END GD21072GDNode__clinit;
PROCEDURE GD21072GDNode__initFields*(this: GD21072GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_21072 := jr_str("Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD21072GDNode__initFields;
PROCEDURE GD21072GDNode__init_1__pO*(this: GD21072GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD21072GDNode := l_jouter
            GDNode__init_1__hI(this, 21072)
            GD21072GDNode__initFields(this)
END GD21072GDNode__init_1__pO;
PROCEDURE GD21072GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD21072GDNode
BEGIN
    GD21072GDNode__clinit()
    NEW(this)
    GD21072GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD21072GDNode__new_1__pO;
PROCEDURE (this: GD21072GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21072GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD21072GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD21072GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD21072GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD21072GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD21072GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD21072GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD21072GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD21072GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21072GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD21142GDNode extends GDNode*)
(*jouter GD21142GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21142GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD21142GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD21142GDNode__sinit: BOOLEAN
PROCEDURE GD21142GDNode__clinit*();
BEGIN
    IF GD21142GDNode__sinit THEN RETURN END
    GD21142GDNode__sinit := TRUE
    GDNode__clinit()
END GD21142GDNode__clinit;
PROCEDURE GD21142GDNode__initFields*(this: GD21142GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD21142GDNode__initFields;
PROCEDURE GD21142GDNode__init_1__pO*(this: GD21142GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD21142GDNode := l_jouter
            GDNode__init_1__hI(this, 21142)
            GD21142GDNode__initFields(this)
END GD21142GDNode__init_1__pO;
PROCEDURE GD21142GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD21142GDNode
BEGIN
    GD21142GDNode__clinit()
    NEW(this)
    GD21142GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD21142GDNode__new_1__pO;

(*jclass GD21172GDNode extends GDNode*)
(*jouter GD21172GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21172GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD21172GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_21172*: Object
  END
VAR
  GD21172GDNode__sinit: BOOLEAN
PROCEDURE GD21172GDNode__clinit*();
BEGIN
    IF GD21172GDNode__sinit THEN RETURN END
    GD21172GDNode__sinit := TRUE
    GDNode__clinit()
END GD21172GDNode__clinit;
PROCEDURE GD21172GDNode__initFields*(this: GD21172GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_21172 := jr_str("Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD21172GDNode__initFields;
PROCEDURE GD21172GDNode__init_1__pO*(this: GD21172GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD21172GDNode := l_jouter
            GDNode__init_1__hI(this, 21172)
            GD21172GDNode__initFields(this)
END GD21172GDNode__init_1__pO;
PROCEDURE GD21172GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD21172GDNode
BEGIN
    GD21172GDNode__clinit()
    NEW(this)
    GD21172GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD21172GDNode__new_1__pO;
PROCEDURE (this: GD21172GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21172GDNode__super_processStats_0__h(this)
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21177__cGDGameGlobals(this.f_gameGlobals)))
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD21172GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD21172GDNode__super_processStats_0__h(this)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21177__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD21172GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD21172GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD21172GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21177__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD21172GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD21172GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21177__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD21172GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21172GDNode__super_processReleasedStats_0__h(this)
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21177__cGDGameGlobals(this.f_gameGlobals)))
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD21241GDNode extends GDNode*)
(*jouter GD21241GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21241GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD21241GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_21241*: Object
  END
VAR
  GD21241GDNode__sinit: BOOLEAN
PROCEDURE GD21241GDNode__clinit*();
BEGIN
    IF GD21241GDNode__sinit THEN RETURN END
    GD21241GDNode__sinit := TRUE
    GDNode__clinit()
END GD21241GDNode__clinit;
PROCEDURE GD21241GDNode__initFields*(this: GD21241GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_21241 := jr_str("Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true")
END GD21241GDNode__initFields;
PROCEDURE GD21241GDNode__init_1__pO*(this: GD21241GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD21241GDNode := l_jouter
            GDNode__init_1__hI(this, 21241)
            GD21241GDNode__initFields(this)
END GD21241GDNode__init_1__pO;
PROCEDURE GD21241GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD21241GDNode
BEGIN
    GD21241GDNode__clinit()
    NEW(this)
    GD21241GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD21241GDNode__new_1__pO;

</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.builtin*)

(*jclass GD0BuiltIn1GDNodes extends Object*)
TYPE
  GD0BuiltIn1GDNodes* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_gameGlobalsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_gdObjectsFactory*: Object
    f_globals*: Object
    f_imageResources*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>*: Object
    f_NODE_17658*: Object
    f_NODE_17688*: Object
    f_NODE_17859*: Object
    f_NODE_17956*: Object
    f_NODE_17979*: Object
    f_NODE_18127*: Object
    f_NODE_18188*: Object
    f_NODE_18375*: Object
    f_NODE_18397*: Object
    f_NODE_18456*: Object
    f_NODE_18935*: Object
    f_NODE_18965*: Object
    f_NODE_19029*: Object
    f_NODE_19136*: Object
    f_NODE_19166*: Object
    f_NODE_19206*: Object
    f_NODE_19236*: Object
    f_NODE_19296*: Object
    f_NODE_19356*: Object
    f_NODE_19416*: Object
    f_NODE_19476*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>*: Object
    f_NODE_19559*: Object
    f_NODE_19676*: Object
    f_NODE_19719*: Object
    f_NODE_19786*: Object
    f_NODE_19906*: Object
    f_NODE_19925*: Object
    f_NODE_19968*: Object
    f_NODE_19987*: Object
    f_NODE_20049*: Object
    f_NODE_20258*: Object
    f_NODE_20455*: Object
    f_NODE_20497*: Object
    f_NODE_20699*: Object
    f_NODE_20805*: Object
    f_NODE_20828*: Object
    f_NODE_20877*: Object
    f_NODE_21095*: Object
    f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>*: Object
    f_NODE_21267*: Object
  END
VAR
  GD0BuiltIn1GDNodes__sinit: BOOLEAN
  GD0BuiltIn1GDNodes__sv_instance*: Object
PROCEDURE GD0BuiltIn1GDNodes__sget_instance*(): Object; BEGIN GD0BuiltIn1GDNodes__clinit(); RETURN GD0BuiltIn1GDNodes__sv_instance END GD0BuiltIn1GDNodes__sget_instance;
PROCEDURE GD0BuiltIn1GDNodes__sset_instance*(v: Object): Object; BEGIN GD0BuiltIn1GDNodes__clinit(); GD0BuiltIn1GDNodes__sv_instance := v; RETURN v END GD0BuiltIn1GDNodes__sset_instance;
PROCEDURE GD0BuiltIn1GDNodes__clinit*();
BEGIN
    IF GD0BuiltIn1GDNodes__sinit THEN RETURN END
    GD0BuiltIn1GDNodes__sinit := TRUE
    Object__clinit()
    GD0BuiltIn1GDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0BuiltIn1GDNodes__clinit;
PROCEDURE GD0BuiltIn1GDNodes__initFields*(this: GD0BuiltIn1GDNodes);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_17658 := GD17658GDNode__new_1__hO(this)
    this.f_NODE_17688 := GD17688GDNode__new_1__hO(this)
    this.f_NODE_17859 := GD17859GDNode__new_1__hO(this)
    this.f_NODE_17956 := GD17956GDNode__new_1__hO(this)
    this.f_NODE_17979 := GD17979GDNode__new_1__hO(this)
    this.f_NODE_18127 := GD18127GDNode__new_1__hO(this)
    this.f_NODE_18188 := GD18188GDNode__new_1__hO(this)
    this.f_NODE_18375 := GD18375GDNode__new_1__hO(this)
    this.f_NODE_18397 := GD18397GDNode__new_1__hO(this)
    this.f_NODE_18456 := GD18456GDNode__new_1__hO(this)
    this.f_NODE_18935 := GD18935GDNode__new_1__hO(this)
    this.f_NODE_18965 := GD18965GDNode__new_1__hO(this)
    this.f_NODE_19029 := GD19029GDNode__new_1__hO(this)
    this.f_NODE_19136 := GD19136GDNode__new_1__hO(this)
    this.f_NODE_19166 := GD19166GDNode__new_1__hO(this)
    this.f_NODE_19206 := GD19206GDNode__new_1__hO(this)
    this.f_NODE_19236 := GD19236GDNode__new_1__hO(this)
    this.f_NODE_19296 := GD19296GDNode__new_1__hO(this)
    this.f_NODE_19356 := GD19356GDNode__new_1__hO(this)
    this.f_NODE_19416 := GD19416GDNode__new_1__hO(this)
    this.f_NODE_19476 := GD19476GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_19559 := GD19559GDNode__new_1__hO(this)
    this.f_NODE_19676 := GD19676GDNode__new_1__hO(this)
    this.f_NODE_19719 := GD19719GDNode__new_1__hO(this)
    this.f_NODE_19786 := GD19786GDNode__new_1__hO(this)
    this.f_NODE_19906 := GD19906GDNode__new_1__hO(this)
    this.f_NODE_19925 := GD19925GDNode__new_1__hO(this)
    this.f_NODE_19968 := GD19968GDNode__new_1__hO(this)
    this.f_NODE_19987 := GD19987GDNode__new_1__hO(this)
    this.f_NODE_20049 := GD20049GDNode__new_1__hO(this)
    this.f_NODE_20258 := GD20258GDNode__new_1__hO(this)
    this.f_NODE_20455 := GD20455GDNode__new_1__hO(this)
    this.f_NODE_20497 := GD20497GDNode__new_1__hO(this)
    this.f_NODE_20699 := GD20699GDNode__new_1__hO(this)
    this.f_NODE_20805 := GD20805GDNode__new_1__hO(this)
    this.f_NODE_20828 := GD20828GDNode__new_1__hO(this)
    this.f_NODE_20877 := GD20877GDNode__new_1__hO(this)
    this.f_NODE_21095 := GD21095GDNode__new_1__hO(this)
    this.f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> := GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__new_1__hO(this)
    this.f_NODE_21267 := GD21267GDNode__new_1__hO(this)
END GD0BuiltIn1GDNodes__initFields;
PROCEDURE GD0BuiltIn1GDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0BuiltIn1GDNodes__clinit()
        IF (GD0BuiltIn1GDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0BuiltIn1GDNodes__sget_instance() := GD0BuiltIn1GDNodes__new_0__h()
        END
        RETURN jcast_GD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__sget_instance())
    RETURN NIL
END GD0BuiltIn1GDNodes__s_getInstance_0__p;
PROCEDURE GD0BuiltIn1GDNodes__init_0__p*(this: GD0BuiltIn1GDNodes);
BEGIN
    Object__init_0__h(this)
    GD0BuiltIn1GDNodes__initFields(this)
END GD0BuiltIn1GDNodes__init_0__p;
PROCEDURE GD0BuiltIn1GDNodes__new_0__p*(): Object;
  VAR this: GD0BuiltIn1GDNodes
BEGIN
    GD0BuiltIn1GDNodes__clinit()
    NEW(this)
    GD0BuiltIn1GDNodes__init_0__p(this)
    RETURN this
END GD0BuiltIn1GDNodes__new_0__p;

(*jclass GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17356"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode__new_1__pO;

(*jclass GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>TYPE
  GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17386"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode__new_1__pO;

(*jclass GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> := jr_str("Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
END GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17416"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__new_1__pO;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_LeftGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_LeftGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 10, l_LeftGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> := jr_str("Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
END GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17506"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__initFields(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>END GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__new_1__pO;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_FireGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_FireGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 12, l_FireGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17596"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode__new_1__pO;

(*jclass GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> := jr_str("Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
END GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node17626"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode__new_1__pO;

(*jclass GD17658GDNode extends GDNode*)
(*jouter GD17658GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD17658GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17658GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD17658GDNode__sinit: BOOLEAN
PROCEDURE GD17658GDNode__clinit*();
BEGIN
    IF GD17658GDNode__sinit THEN RETURN END
    GD17658GDNode__sinit := TRUE
    GDNode__clinit()
END GD17658GDNode__clinit;
PROCEDURE GD17658GDNode__initFields*(this: GD17658GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD17658GDNode__initFields;
PROCEDURE GD17658GDNode__init_1__pO*(this: GD17658GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17658GDNode := l_jouter
            GDNode__init_1__hI(this, 17658)
            GD17658GDNode__initFields(this)
END GD17658GDNode__init_1__pO;
PROCEDURE GD17658GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17658GDNode
BEGIN
    GD17658GDNode__clinit()
    NEW(this)
    GD17658GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17658GDNode__new_1__pO;

(*jclass GD17688GDNode extends GDNode*)
(*jouter GD17688GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD17688GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17688GDNode*: Object
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_17688*: Object
  END
VAR
  GD17688GDNode__sinit: BOOLEAN
PROCEDURE GD17688GDNode__clinit*();
BEGIN
    IF GD17688GDNode__sinit THEN RETURN END
    GD17688GDNode__sinit := TRUE
    GDNode__clinit()
END GD17688GDNode__clinit;
PROCEDURE GD17688GDNode__initFields*(this: GD17688GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_17688 := jr_str("Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
END GD17688GDNode__initFields;
PROCEDURE GD17688GDNode__init_1__pO*(this: GD17688GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17688GDNode := l_jouter
            GDNode__init_1__hI(this, 17688)
            GD17688GDNode__initFields(this)
END GD17688GDNode__init_1__pO;
PROCEDURE GD17688GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17688GDNode
BEGIN
    GD17688GDNode__clinit()
    NEW(this)
    GD17688GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17688GDNode__new_1__pO;

(*jclass GD17859GDNode extends GDNode*)
(*jouter GD17859GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD17859GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17859GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_17859*: Object
  END
VAR
  GD17859GDNode__sinit: BOOLEAN
PROCEDURE GD17859GDNode__clinit*();
BEGIN
    IF GD17859GDNode__sinit THEN RETURN END
    GD17859GDNode__sinit := TRUE
    GDNode__clinit()
END GD17859GDNode__clinit;
PROCEDURE GD17859GDNode__initFields*(this: GD17859GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_17859 := jr_str("Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
END GD17859GDNode__initFields;
PROCEDURE GD17859GDNode__init_1__pO*(this: GD17859GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17859GDNode := l_jouter
            GDNode__init_1__hI(this, 17859)
            GD17859GDNode__initFields(this)
END GD17859GDNode__init_1__pO;
PROCEDURE GD17859GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17859GDNode
BEGIN
    GD17859GDNode__clinit()
    NEW(this)
    GD17859GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17859GDNode__new_1__pO;
PROCEDURE (this: GD17859GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD17859GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD17859GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD17859GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD17859GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17859GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD17859GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD17859GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD17859GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD17859GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD17859GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD17859GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_BackgroundGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_BackgroundGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 8, l_BackgroundGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17864__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17885__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD17956GDNode extends GDNode*)
(*jouter GD17956GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD17956GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17956GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_17956*: Object
  END
VAR
  GD17956GDNode__sinit: BOOLEAN
PROCEDURE GD17956GDNode__clinit*();
BEGIN
    IF GD17956GDNode__sinit THEN RETURN END
    GD17956GDNode__sinit := TRUE
    GDNode__clinit()
END GD17956GDNode__clinit;
PROCEDURE GD17956GDNode__initFields*(this: GD17956GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_17956 := jr_str("Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD17956GDNode__initFields;
PROCEDURE GD17956GDNode__init_1__pO*(this: GD17956GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17956GDNode := l_jouter
            GDNode__init_1__hI(this, 17956)
            GD17956GDNode__initFields(this)
END GD17956GDNode__init_1__pO;
PROCEDURE GD17956GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17956GDNode
BEGIN
    GD17956GDNode__clinit()
    NEW(this)
    GD17956GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17956GDNode__new_1__pO;
PROCEDURE (this: GD17956GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD17956GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17961__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17979__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD17956GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD17956GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17961__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17979__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD17956GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD17956GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17956GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17961__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17979__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD17956GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD17956GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17961__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17979__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD17956GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD17956GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17961__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17979__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD17979GDNode extends GDNode*)
(*jouter GD17979GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD17979GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD17979GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdStrings*: Object
    f_EVENT_AS_STRING_17979*: Object
    f_iterationTotal*: INT64
  END
VAR
  GD17979GDNode__sinit: BOOLEAN
PROCEDURE GD17979GDNode__clinit*();
BEGIN
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    IF GD17979GDNode__sinit THEN RETURN END
    GD17979GDNode__sinit := TRUE
    GDNode__clinit()
END GD17979GDNode__clinit;
PROCEDURE GD17979GDNode__initFields*(this: GD17979GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdStrings := GDStrings__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_17979 := jr_str("Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=")
END GD17979GDNode__initFields;
PROCEDURE GD17979GDNode__init_1__pO*(this: GD17979GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD17979GDNode := l_jouter
            GDNode__init_1__hI(this, 17979)
            GD17979GDNode__initFields(this)
END GD17979GDNode__init_1__pO;
PROCEDURE GD17979GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD17979GDNode
BEGIN
    GD17979GDNode__clinit()
    NEW(this)
    GD17979GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD17979GDNode__new_1__pO;
PROCEDURE (this: GD17979GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD17979GDNode__super_processStats_0__h(this)
            this.f_iterationTotal := 0
            WHILE jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17981__cGDGameGlobals(this.f_gameGlobals))) DO
                this.f_iterationTotal := this.f_iterationTotal + 1
                IF (jr_lrem(this.f_iterationTotal, 10000) = 0) THEN
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(jr_concat(this.f_EVENT_AS_STRING_17979, jgetf_LONG_RUNNING_WHILE_LOOP__cGDStrings(this.f_gdStrings)), jr_strJ(this.f_iterationTotal)), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                END
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18027__cGDGameGlobals(this.f_gameGlobals)))
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18067__cGDGameGlobals(this.f_gameGlobals)))
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18107__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD17979GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD17979GDNode__super_processStats_0__h(this)
            this.f_iterationTotal := 0
            WHILE jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17981__cGDGameGlobals(this.f_gameGlobals)), l_index3) DO
                this.f_iterationTotal := this.f_iterationTotal + 1
                IF (jr_lrem(this.f_iterationTotal, 10000) = 0) THEN
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(jr_concat(this.f_EVENT_AS_STRING_17979, jgetf_LONG_RUNNING_WHILE_LOOP__cGDStrings(this.f_gdStrings)), jr_strJ(this.f_iterationTotal)), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                END
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18027__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals)))
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18067__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals)))
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18107__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD17979GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD17979GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17979GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            this.f_iterationTotal := 0
            WHILE jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17981__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) DO
                this.f_iterationTotal := this.f_iterationTotal + 1
                IF (jr_lrem(this.f_iterationTotal, 10000) = 0) THEN
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(jr_concat(this.f_EVENT_AS_STRING_17979, jgetf_LONG_RUNNING_WHILE_LOOP__cGDStrings(this.f_gdStrings)), jr_strJ(this.f_iterationTotal)), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                END
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18027__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals)))
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18067__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals)))
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18107__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD17979GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD17979GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            this.f_iterationTotal := 0
            WHILE jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17981__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) DO
                this.f_iterationTotal := this.f_iterationTotal + 1
                IF (jr_lrem(this.f_iterationTotal, 10000) = 0) THEN
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(jr_concat(this.f_EVENT_AS_STRING_17979, jgetf_LONG_RUNNING_WHILE_LOOP__cGDStrings(this.f_gdStrings)), jr_strJ(this.f_iterationTotal)), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                END
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18027__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18067__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18107__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;

(*jclass GD18127GDNode extends GDNode*)
(*jouter GD18127GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18127GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18127GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18127*: Object
  END
VAR
  GD18127GDNode__sinit: BOOLEAN
PROCEDURE GD18127GDNode__clinit*();
BEGIN
    IF GD18127GDNode__sinit THEN RETURN END
    GD18127GDNode__sinit := TRUE
    GDNode__clinit()
END GD18127GDNode__clinit;
PROCEDURE GD18127GDNode__initFields*(this: GD18127GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18127 := jr_str("Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD18127GDNode__initFields;
PROCEDURE GD18127GDNode__init_1__pO*(this: GD18127GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18127GDNode := l_jouter
            GDNode__init_1__hI(this, 18127)
            GD18127GDNode__initFields(this)
END GD18127GDNode__init_1__pO;
PROCEDURE GD18127GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18127GDNode
BEGIN
    GD18127GDNode__clinit()
    NEW(this)
    GD18127GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18127GDNode__new_1__pO;
PROCEDURE (this: GD18127GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18127GDNode__super_processStats_0__h(this)
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18132__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18150__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18168__cGDGameGlobals(this.f_gameGlobals)))
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18127GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18127GDNode__super_processStats_0__h(this)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18132__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18150__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18168__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18127GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18127GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18127GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18132__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18150__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18168__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18127GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18127GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18132__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18150__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18168__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18127GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18127GDNode__super_processReleasedStats_0__h(this)
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18132__cGDGameGlobals(this.f_gameGlobals)))
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18150__cGDGameGlobals(this.f_gameGlobals)))
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18168__cGDGameGlobals(this.f_gameGlobals)))
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18188GDNode extends GDNode*)
(*jouter GD18188GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18188GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18188GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18188*: Object
  END
VAR
  GD18188GDNode__sinit: BOOLEAN
PROCEDURE GD18188GDNode__clinit*();
BEGIN
    IF GD18188GDNode__sinit THEN RETURN END
    GD18188GDNode__sinit := TRUE
    GDNode__clinit()
END GD18188GDNode__clinit;
PROCEDURE GD18188GDNode__initFields*(this: GD18188GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18188 := jr_str("Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD18188GDNode__initFields;
PROCEDURE GD18188GDNode__init_1__pO*(this: GD18188GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18188GDNode := l_jouter
            GDNode__init_1__hI(this, 18188)
            GD18188GDNode__initFields(this)
END GD18188GDNode__init_1__pO;
PROCEDURE GD18188GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18188GDNode
BEGIN
    GD18188GDNode__clinit()
    NEW(this)
    GD18188GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18188GDNode__new_1__pO;
PROCEDURE (this: GD18188GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18188GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18188GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18188GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18188GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18188GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18188GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18188GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18188GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18188GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18188GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18375GDNode extends GDNode*)
(*jouter GD18375GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18375GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18375GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18375*: Object
  END
VAR
  GD18375GDNode__sinit: BOOLEAN
PROCEDURE GD18375GDNode__clinit*();
BEGIN
    IF GD18375GDNode__sinit THEN RETURN END
    GD18375GDNode__sinit := TRUE
    GDNode__clinit()
END GD18375GDNode__clinit;
PROCEDURE GD18375GDNode__initFields*(this: GD18375GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18375 := jr_str("Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD18375GDNode__initFields;
PROCEDURE GD18375GDNode__init_1__pO*(this: GD18375GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18375GDNode := l_jouter
            GDNode__init_1__hI(this, 18375)
            GD18375GDNode__initFields(this)
END GD18375GDNode__init_1__pO;
PROCEDURE GD18375GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18375GDNode
BEGIN
    GD18375GDNode__clinit()
    NEW(this)
    GD18375GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18375GDNode__new_1__pO;
PROCEDURE (this: GD18375GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18375GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18380__cGDGameGlobals(this.f_gameGlobals))) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18397__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18551__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18711__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18890__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18965__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19166__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18375GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18375GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18380__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18397__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18551__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18711__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18890__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18965__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19166__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18375GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18375GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18375GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18380__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18397__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18551__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18711__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18890__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18965__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19166__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18375GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18375GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18380__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18397__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18551__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18711__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18890__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18965__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19166__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18375GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18375GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18380__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18397__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18551__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18711__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18890__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18965__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19166__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18397GDNode extends GDNode*)
(*jouter GD18397GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18397GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18397GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18397*: Object
  END
VAR
  GD18397GDNode__sinit: BOOLEAN
PROCEDURE GD18397GDNode__clinit*();
BEGIN
    IF GD18397GDNode__sinit THEN RETURN END
    GD18397GDNode__sinit := TRUE
    GDNode__clinit()
END GD18397GDNode__clinit;
PROCEDURE GD18397GDNode__initFields*(this: GD18397GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18397 := jr_str("Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
END GD18397GDNode__initFields;
PROCEDURE GD18397GDNode__init_1__pO*(this: GD18397GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18397GDNode := l_jouter
            GDNode__init_1__hI(this, 18397)
            GD18397GDNode__initFields(this)
END GD18397GDNode__init_1__pO;
PROCEDURE GD18397GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18397GDNode
BEGIN
    GD18397GDNode__clinit()
    NEW(this)
    GD18397GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18397GDNode__new_1__pO;
PROCEDURE (this: GD18397GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD18397GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_Invader1GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD18397GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD18397GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18397GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18397GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD18397GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18397GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD18397GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_Invader1GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD18397GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD18397GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD18397GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_Invader1GDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_Invader1GDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 4, l_Invader1GDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18402__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18420__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18438__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18456__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD18456GDNode extends GDNode*)
(*jouter GD18456GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18456GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18456GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18456*: Object
  END
VAR
  GD18456GDNode__sinit: BOOLEAN
PROCEDURE GD18456GDNode__clinit*();
BEGIN
    IF GD18456GDNode__sinit THEN RETURN END
    GD18456GDNode__sinit := TRUE
    GDNode__clinit()
END GD18456GDNode__clinit;
PROCEDURE GD18456GDNode__initFields*(this: GD18456GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18456 := jr_str("Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
END GD18456GDNode__initFields;
PROCEDURE GD18456GDNode__init_1__pO*(this: GD18456GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18456GDNode := l_jouter
            GDNode__init_1__hI(this, 18456)
            GD18456GDNode__initFields(this)
END GD18456GDNode__init_1__pO;
PROCEDURE GD18456GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18456GDNode
BEGIN
    GD18456GDNode__clinit()
    NEW(this)
    GD18456GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18456GDNode__new_1__pO;
PROCEDURE (this: GD18456GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18456GDNode__super_processStats_0__h(this)
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18461__cGDGameGlobals(this.f_gameGlobals)))
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD18456GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD18456GDNode__super_processStats_0__h(this)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18461__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD18456GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18456GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18456GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18461__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18456GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18456GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18461__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD18456GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD18456GDNode__super_processReleasedStats_0__h(this)
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18461__cGDGameGlobals(this.f_gameGlobals)))
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD18935GDNode extends GDNode*)
(*jouter GD18935GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18935GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18935GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD18935GDNode__sinit: BOOLEAN
PROCEDURE GD18935GDNode__clinit*();
BEGIN
    IF GD18935GDNode__sinit THEN RETURN END
    GD18935GDNode__sinit := TRUE
    GDNode__clinit()
END GD18935GDNode__clinit;
PROCEDURE GD18935GDNode__initFields*(this: GD18935GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD18935GDNode__initFields;
PROCEDURE GD18935GDNode__init_1__pO*(this: GD18935GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18935GDNode := l_jouter
            GDNode__init_1__hI(this, 18935)
            GD18935GDNode__initFields(this)
END GD18935GDNode__init_1__pO;
PROCEDURE GD18935GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18935GDNode
BEGIN
    GD18935GDNode__clinit()
    NEW(this)
    GD18935GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18935GDNode__new_1__pO;

(*jclass GD18965GDNode extends GDNode*)
(*jouter GD18965GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18965GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD18965GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_18965*: Object
  END
VAR
  GD18965GDNode__sinit: BOOLEAN
PROCEDURE GD18965GDNode__clinit*();
BEGIN
    IF GD18965GDNode__sinit THEN RETURN END
    GD18965GDNode__sinit := TRUE
    GDNode__clinit()
END GD18965GDNode__clinit;
PROCEDURE GD18965GDNode__initFields*(this: GD18965GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18965 := jr_str("Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
END GD18965GDNode__initFields;
PROCEDURE GD18965GDNode__init_1__pO*(this: GD18965GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD18965GDNode := l_jouter
            GDNode__init_1__hI(this, 18965)
            GD18965GDNode__initFields(this)
END GD18965GDNode__init_1__pO;
PROCEDURE GD18965GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD18965GDNode
BEGIN
    GD18965GDNode__clinit()
    NEW(this)
    GD18965GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD18965GDNode__new_1__pO;
PROCEDURE (this: GD18965GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_size3: INT32
    l_gdGameLayerList: Object
    l_index3: INT32
BEGIN
            GD18965GDNode__super_processStats_0__h(this)
            l_size3 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
            l_index3 := 0
            WHILE (l_index3 &lt; l_size3) DO
                l_gdGameLayerList := jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_index3))
                GD18965GDNode__u_processList_1__hO(this, l_gdGameLayerList)
                l_index3 := l_index3 + 1
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD18965GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD18965GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18965GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD18965GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD18965GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_size3: INT32
    l_gdGameLayerList: Object
    l_index3: INT32
BEGIN
            GD18965GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_size3 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
            l_index3 := 0
            WHILE (l_index3 &lt; l_size3) DO
                l_gdGameLayerList := jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_index3))
                GD18965GDNode__u_processList_1__hO(this, l_gdGameLayerList)
                l_index3 := l_index3 + 1
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD18965GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD18965GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_EnemyGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_EnemyGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_EnemyGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18970__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19072__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD19029GDNode extends GDNode*)
(*jouter GD19029GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19029GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19029GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19029*: Object
  END
VAR
  GD19029GDNode__sinit: BOOLEAN
PROCEDURE GD19029GDNode__clinit*();
BEGIN
    IF GD19029GDNode__sinit THEN RETURN END
    GD19029GDNode__sinit := TRUE
    GDNode__clinit()
END GD19029GDNode__clinit;
PROCEDURE GD19029GDNode__initFields*(this: GD19029GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19029 := jr_str("Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=")
END GD19029GDNode__initFields;
PROCEDURE GD19029GDNode__init_1__pO*(this: GD19029GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19029GDNode := l_jouter
            GDNode__init_1__hI(this, 19029)
            GD19029GDNode__initFields(this)
END GD19029GDNode__init_1__pO;
PROCEDURE GD19029GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19029GDNode
BEGIN
    GD19029GDNode__clinit()
    NEW(this)
    GD19029GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19029GDNode__new_1__pO;
PROCEDURE (this: GD19029GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19029GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19034__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19052__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19029GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19029GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19034__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19052__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19029GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19029GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19029GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19034__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19052__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19029GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19029GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19034__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19052__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19029GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19029GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19034__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19052__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19136GDNode extends GDNode*)
(*jouter GD19136GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19136GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19136GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD19136GDNode__sinit: BOOLEAN
PROCEDURE GD19136GDNode__clinit*();
BEGIN
    IF GD19136GDNode__sinit THEN RETURN END
    GD19136GDNode__sinit := TRUE
    GDNode__clinit()
END GD19136GDNode__clinit;
PROCEDURE GD19136GDNode__initFields*(this: GD19136GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD19136GDNode__initFields;
PROCEDURE GD19136GDNode__init_1__pO*(this: GD19136GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19136GDNode := l_jouter
            GDNode__init_1__hI(this, 19136)
            GD19136GDNode__initFields(this)
END GD19136GDNode__init_1__pO;
PROCEDURE GD19136GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19136GDNode
BEGIN
    GD19136GDNode__clinit()
    NEW(this)
    GD19136GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19136GDNode__new_1__pO;

(*jclass GD19166GDNode extends GDNode*)
(*jouter GD19166GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19166GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19166GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19166*: Object
  END
VAR
  GD19166GDNode__sinit: BOOLEAN
PROCEDURE GD19166GDNode__clinit*();
BEGIN
    IF GD19166GDNode__sinit THEN RETURN END
    GD19166GDNode__sinit := TRUE
    GDNode__clinit()
END GD19166GDNode__clinit;
PROCEDURE GD19166GDNode__initFields*(this: GD19166GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19166 := jr_str("Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD19166GDNode__initFields;
PROCEDURE GD19166GDNode__init_1__pO*(this: GD19166GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19166GDNode := l_jouter
            GDNode__init_1__hI(this, 19166)
            GD19166GDNode__initFields(this)
END GD19166GDNode__init_1__pO;
PROCEDURE GD19166GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19166GDNode
BEGIN
    GD19166GDNode__clinit()
    NEW(this)
    GD19166GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19166GDNode__new_1__pO;
PROCEDURE (this: GD19166GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19166GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19171__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19190__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19166GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19166GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19171__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19190__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19166GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19166GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19166GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19171__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19190__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19166GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19166GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19171__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19190__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19166GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19166GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19171__cGDGameGlobals(this.f_gameGlobals))) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19190__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19206GDNode extends GDNode*)
(*jouter GD19206GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19206GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19206GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD19206GDNode__sinit: BOOLEAN
PROCEDURE GD19206GDNode__clinit*();
BEGIN
    IF GD19206GDNode__sinit THEN RETURN END
    GD19206GDNode__sinit := TRUE
    GDNode__clinit()
END GD19206GDNode__clinit;
PROCEDURE GD19206GDNode__initFields*(this: GD19206GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD19206GDNode__initFields;
PROCEDURE GD19206GDNode__init_1__pO*(this: GD19206GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19206GDNode := l_jouter
            GDNode__init_1__hI(this, 19206)
            GD19206GDNode__initFields(this)
END GD19206GDNode__init_1__pO;
PROCEDURE GD19206GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19206GDNode
BEGIN
    GD19206GDNode__clinit()
    NEW(this)
    GD19206GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19206GDNode__new_1__pO;

(*jclass GD19236GDNode extends GDNode*)
(*jouter GD19236GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19236GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19236GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19236*: Object
  END
VAR
  GD19236GDNode__sinit: BOOLEAN
PROCEDURE GD19236GDNode__clinit*();
BEGIN
    IF GD19236GDNode__sinit THEN RETURN END
    GD19236GDNode__sinit := TRUE
    GDNode__clinit()
END GD19236GDNode__clinit;
PROCEDURE GD19236GDNode__initFields*(this: GD19236GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19236 := jr_str("Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD19236GDNode__initFields;
PROCEDURE GD19236GDNode__init_1__pO*(this: GD19236GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19236GDNode := l_jouter
            GDNode__init_1__hI(this, 19236)
            GD19236GDNode__initFields(this)
END GD19236GDNode__init_1__pO;
PROCEDURE GD19236GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19236GDNode
BEGIN
    GD19236GDNode__clinit()
    NEW(this)
    GD19236GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19236GDNode__new_1__pO;
PROCEDURE (this: GD19236GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19236GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19241__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19259__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19277__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19236GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19236GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19241__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19259__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19277__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19236GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19236GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19236GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19241__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19259__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19277__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19236GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19236GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19241__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19259__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19277__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19236GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19236GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19241__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19259__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19277__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19296GDNode extends GDNode*)
(*jouter GD19296GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19296GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19296GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19296*: Object
  END
VAR
  GD19296GDNode__sinit: BOOLEAN
PROCEDURE GD19296GDNode__clinit*();
BEGIN
    IF GD19296GDNode__sinit THEN RETURN END
    GD19296GDNode__sinit := TRUE
    GDNode__clinit()
END GD19296GDNode__clinit;
PROCEDURE GD19296GDNode__initFields*(this: GD19296GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19296 := jr_str("Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD19296GDNode__initFields;
PROCEDURE GD19296GDNode__init_1__pO*(this: GD19296GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19296GDNode := l_jouter
            GDNode__init_1__hI(this, 19296)
            GD19296GDNode__initFields(this)
END GD19296GDNode__init_1__pO;
PROCEDURE GD19296GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19296GDNode
BEGIN
    GD19296GDNode__clinit()
    NEW(this)
    GD19296GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19296GDNode__new_1__pO;
PROCEDURE (this: GD19296GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19296GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19301__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19319__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19337__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19296GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19296GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19301__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19319__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19337__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19296GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19296GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19296GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19301__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19319__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19337__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19296GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19296GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19301__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19319__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19337__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19296GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19296GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19301__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19319__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19337__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19356GDNode extends GDNode*)
(*jouter GD19356GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19356GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19356GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19356*: Object
  END
VAR
  GD19356GDNode__sinit: BOOLEAN
PROCEDURE GD19356GDNode__clinit*();
BEGIN
    IF GD19356GDNode__sinit THEN RETURN END
    GD19356GDNode__sinit := TRUE
    GDNode__clinit()
END GD19356GDNode__clinit;
PROCEDURE GD19356GDNode__initFields*(this: GD19356GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19356 := jr_str("Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD19356GDNode__initFields;
PROCEDURE GD19356GDNode__init_1__pO*(this: GD19356GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19356GDNode := l_jouter
            GDNode__init_1__hI(this, 19356)
            GD19356GDNode__initFields(this)
END GD19356GDNode__init_1__pO;
PROCEDURE GD19356GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19356GDNode
BEGIN
    GD19356GDNode__clinit()
    NEW(this)
    GD19356GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19356GDNode__new_1__pO;
PROCEDURE (this: GD19356GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19356GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19361__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19379__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19397__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19356GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19356GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19361__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19379__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19397__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19356GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19356GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19356GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19361__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19379__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19397__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19356GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19356GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19361__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19379__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19397__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19356GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19356GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19361__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19379__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19397__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19416GDNode extends GDNode*)
(*jouter GD19416GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19416GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19416GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19416*: Object
  END
VAR
  GD19416GDNode__sinit: BOOLEAN
PROCEDURE GD19416GDNode__clinit*();
BEGIN
    IF GD19416GDNode__sinit THEN RETURN END
    GD19416GDNode__sinit := TRUE
    GDNode__clinit()
END GD19416GDNode__clinit;
PROCEDURE GD19416GDNode__initFields*(this: GD19416GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19416 := jr_str("Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD19416GDNode__initFields;
PROCEDURE GD19416GDNode__init_1__pO*(this: GD19416GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19416GDNode := l_jouter
            GDNode__init_1__hI(this, 19416)
            GD19416GDNode__initFields(this)
END GD19416GDNode__init_1__pO;
PROCEDURE GD19416GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19416GDNode
BEGIN
    GD19416GDNode__clinit()
    NEW(this)
    GD19416GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19416GDNode__new_1__pO;
PROCEDURE (this: GD19416GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19416GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19421__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19439__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19457__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19416GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19416GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19421__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19439__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19457__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19416GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>PROCEDURE (this: GD19416GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19416GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19421__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19439__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19457__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19416GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19416GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19421__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19439__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19457__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19416GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19416GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19421__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19439__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19457__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19476GDNode extends GDNode*)
(*jouter GD19476GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19476GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19476GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19476*: Object
  END
VAR
  GD19476GDNode__sinit: BOOLEAN
PROCEDURE GD19476GDNode__clinit*();
BEGIN
    IF GD19476GDNode__sinit THEN RETURN END
    GD19476GDNode__sinit := TRUE
    GDNode__clinit()
END GD19476GDNode__clinit;
PROCEDURE GD19476GDNode__initFields*(this: GD19476GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19476 := jr_str("Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD19476GDNode__initFields;
PROCEDURE GD19476GDNode__init_1__pO*(this: GD19476GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19476GDNode := l_jouter
            GDNode__init_1__hI(this, 19476)
            GD19476GDNode__initFields(this)
END GD19476GDNode__init_1__pO;
PROCEDURE GD19476GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19476GDNode
BEGIN
    GD19476GDNode__clinit()
    NEW(this)
    GD19476GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19476GDNode__new_1__pO;
PROCEDURE (this: GD19476GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19476GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19481__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19499__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19517__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19476GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19476GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19481__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19499__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19517__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19476GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19476GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19476GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19481__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19499__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19517__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19476GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19476GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19481__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19499__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19517__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19476GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19476GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19481__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19499__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19517__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> := jr_str("Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node19536"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__clinit()
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>    NEW(this)
    GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__new_1__pO;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19559GDNode extends GDNode*)
(*jouter GD19559GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19559GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19559GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19559*: Object
  END
VAR
  GD19559GDNode__sinit: BOOLEAN
PROCEDURE GD19559GDNode__clinit*();
BEGIN
    IF GD19559GDNode__sinit THEN RETURN END
    GD19559GDNode__sinit := TRUE
    GDNode__clinit()
END GD19559GDNode__clinit;
PROCEDURE GD19559GDNode__initFields*(this: GD19559GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19559 := jr_str("Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD19559GDNode__initFields;
PROCEDURE GD19559GDNode__init_1__pO*(this: GD19559GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19559GDNode := l_jouter
            GDNode__init_1__hI(this, 19559)
            GD19559GDNode__initFields(this)
END GD19559GDNode__init_1__pO;
PROCEDURE GD19559GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19559GDNode
BEGIN
    GD19559GDNode__clinit()
    NEW(this)
    GD19559GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19559GDNode__new_1__pO;
PROCEDURE (this: GD19559GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19559GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19559GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19559GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19559GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19559GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19559GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19564__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19578__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19592__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19606__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19620__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19634__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19652__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19719__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19786__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19559GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19559GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19564__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19578__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19592__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19606__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19620__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19634__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19652__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19719__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19786__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19559GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19559GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19564__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19578__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19592__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19606__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19620__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19634__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19652__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19719__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19786__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19676GDNode extends GDNode*)
(*jouter GD19676GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19676GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19676GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19676*: Object
  END
VAR
  GD19676GDNode__sinit: BOOLEAN
PROCEDURE GD19676GDNode__clinit*();
BEGIN
    IF GD19676GDNode__sinit THEN RETURN END
    GD19676GDNode__sinit := TRUE
    GDNode__clinit()
END GD19676GDNode__clinit;
PROCEDURE GD19676GDNode__initFields*(this: GD19676GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19676 := jr_str("Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
END GD19676GDNode__initFields;
PROCEDURE GD19676GDNode__init_1__pO*(this: GD19676GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19676GDNode := l_jouter
            GDNode__init_1__hI(this, 19676)
            GD19676GDNode__initFields(this)
END GD19676GDNode__init_1__pO;
PROCEDURE GD19676GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19676GDNode
BEGIN
    GD19676GDNode__clinit()
    NEW(this)
    GD19676GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19676GDNode__new_1__pO;
PROCEDURE (this: GD19676GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19676GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19681__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19699__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19676GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19676GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19681__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19699__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19676GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19676GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19676GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19681__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19699__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19676GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19676GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19681__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19699__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19676GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19676GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19681__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19699__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19719GDNode extends GDNode*)
(*jouter GD19719GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19719GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19719GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19719*: Object
  END
VAR
  GD19719GDNode__sinit: BOOLEAN
PROCEDURE GD19719GDNode__clinit*();
BEGIN
    IF GD19719GDNode__sinit THEN RETURN END
    GD19719GDNode__sinit := TRUE
    GDNode__clinit()
END GD19719GDNode__clinit;
PROCEDURE GD19719GDNode__initFields*(this: GD19719GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19719 := jr_str("Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD19719GDNode__initFields;
PROCEDURE GD19719GDNode__init_1__pO*(this: GD19719GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19719GDNode := l_jouter
            GDNode__init_1__hI(this, 19719)
            GD19719GDNode__initFields(this)
END GD19719GDNode__init_1__pO;
PROCEDURE GD19719GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19719GDNode
BEGIN
    GD19719GDNode__clinit()
    NEW(this)
    GD19719GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19719GDNode__new_1__pO;
PROCEDURE (this: GD19719GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19719GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19719GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19719GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19719GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19719GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19719GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19724__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19743__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19719GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19719GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19724__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19743__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19719GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19719GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19724__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19743__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19786GDNode extends GDNode*)
(*jouter GD19786GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19786GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19786GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19786*: Object
  END
VAR
  GD19786GDNode__sinit: BOOLEAN
PROCEDURE GD19786GDNode__clinit*();
BEGIN
    IF GD19786GDNode__sinit THEN RETURN END
    GD19786GDNode__sinit := TRUE
    GDNode__clinit()
END GD19786GDNode__clinit;
PROCEDURE GD19786GDNode__initFields*(this: GD19786GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19786 := jr_str("Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD19786GDNode__initFields;
PROCEDURE GD19786GDNode__init_1__pO*(this: GD19786GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19786GDNode := l_jouter
            GDNode__init_1__hI(this, 19786)
            GD19786GDNode__initFields(this)
END GD19786GDNode__init_1__pO;
PROCEDURE GD19786GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19786GDNode
BEGIN
    GD19786GDNode__clinit()
    NEW(this)
    GD19786GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19786GDNode__new_1__pO;
PROCEDURE (this: GD19786GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19786GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19786GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19786GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19786GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19786GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19786GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19791__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19810__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19786GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>BEGIN
            GD19786GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19791__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19810__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19786GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19786GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19791__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19810__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19906GDNode extends GDNode*)
(*jouter GD19906GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19906GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19906GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19906*: Object
  END
VAR
  GD19906GDNode__sinit: BOOLEAN
PROCEDURE GD19906GDNode__clinit*();
BEGIN
    IF GD19906GDNode__sinit THEN RETURN END
    GD19906GDNode__sinit := TRUE
    GDNode__clinit()
END GD19906GDNode__clinit;
PROCEDURE GD19906GDNode__initFields*(this: GD19906GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19906 := jr_str("Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD19906GDNode__initFields;
PROCEDURE GD19906GDNode__init_1__pO*(this: GD19906GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19906GDNode := l_jouter
            GDNode__init_1__hI(this, 19906)
            GD19906GDNode__initFields(this)
END GD19906GDNode__init_1__pO;
PROCEDURE GD19906GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19906GDNode
BEGIN
    GD19906GDNode__clinit()
    NEW(this)
    GD19906GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19906GDNode__new_1__pO;
PROCEDURE (this: GD19906GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19906GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19906GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19906GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19906GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19906GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19906GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19911__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19925__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19906GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19906GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19911__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19925__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19906GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19906GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19911__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19925__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19925GDNode extends GDNode*)
(*jouter GD19925GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19925GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19925GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19925*: Object
  END
VAR
  GD19925GDNode__sinit: BOOLEAN
PROCEDURE GD19925GDNode__clinit*();
BEGIN
    IF GD19925GDNode__sinit THEN RETURN END
    GD19925GDNode__sinit := TRUE
    GDNode__clinit()
END GD19925GDNode__clinit;
PROCEDURE GD19925GDNode__initFields*(this: GD19925GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19925 := jr_str("Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD19925GDNode__initFields;
PROCEDURE GD19925GDNode__init_1__pO*(this: GD19925GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19925GDNode := l_jouter
            GDNode__init_1__hI(this, 19925)
            GD19925GDNode__initFields(this)
END GD19925GDNode__init_1__pO;
PROCEDURE GD19925GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19925GDNode
BEGIN
    GD19925GDNode__clinit()
    NEW(this)
    GD19925GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19925GDNode__new_1__pO;
PROCEDURE (this: GD19925GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19925GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19930__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19948__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19925GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19925GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19930__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19948__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19925GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19925GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19925GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19930__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19948__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19925GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19925GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19930__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19948__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19925GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19925GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19930__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19948__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19968GDNode extends GDNode*)
(*jouter GD19968GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19968GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19968GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19968*: Object
  END
VAR
  GD19968GDNode__sinit: BOOLEAN
PROCEDURE GD19968GDNode__clinit*();
BEGIN
    IF GD19968GDNode__sinit THEN RETURN END
    GD19968GDNode__sinit := TRUE
    GDNode__clinit()
END GD19968GDNode__clinit;
PROCEDURE GD19968GDNode__initFields*(this: GD19968GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>    this.f_EVENT_AS_STRING_19968 := jr_str("Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD19968GDNode__initFields;
PROCEDURE GD19968GDNode__init_1__pO*(this: GD19968GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19968GDNode := l_jouter
            GDNode__init_1__hI(this, 19968)
            GD19968GDNode__initFields(this)
END GD19968GDNode__init_1__pO;
PROCEDURE GD19968GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19968GDNode
BEGIN
    GD19968GDNode__clinit()
    NEW(this)
    GD19968GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19968GDNode__new_1__pO;
PROCEDURE (this: GD19968GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19968GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19968GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19968GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19968GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19968GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19968GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19973__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19987__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19968GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19968GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19973__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19987__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19968GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19968GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19973__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19987__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD19987GDNode extends GDNode*)
(*jouter GD19987GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD19987GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD19987GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_19987*: Object
  END
VAR
  GD19987GDNode__sinit: BOOLEAN
PROCEDURE GD19987GDNode__clinit*();
BEGIN
    IF GD19987GDNode__sinit THEN RETURN END
    GD19987GDNode__sinit := TRUE
    GDNode__clinit()
END GD19987GDNode__clinit;
PROCEDURE GD19987GDNode__initFields*(this: GD19987GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_19987 := jr_str("Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD19987GDNode__initFields;
PROCEDURE GD19987GDNode__init_1__pO*(this: GD19987GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD19987GDNode := l_jouter
            GDNode__init_1__hI(this, 19987)
            GD19987GDNode__initFields(this)
END GD19987GDNode__init_1__pO;
PROCEDURE GD19987GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD19987GDNode
BEGIN
    GD19987GDNode__clinit()
    NEW(this)
    GD19987GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD19987GDNode__new_1__pO;
PROCEDURE (this: GD19987GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19987GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19992__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20010__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD19987GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD19987GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19992__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20010__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD19987GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD19987GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD19987GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19992__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20010__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD19987GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD19987GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19992__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20010__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD19987GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD19987GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19992__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20010__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20049GDNode extends GDNode*)
(*jouter GD20049GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20049GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20049GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20049*: Object
  END
VAR
  GD20049GDNode__sinit: BOOLEAN
PROCEDURE GD20049GDNode__clinit*();
BEGIN
    IF GD20049GDNode__sinit THEN RETURN END
    GD20049GDNode__sinit := TRUE
    GDNode__clinit()
END GD20049GDNode__clinit;
PROCEDURE GD20049GDNode__initFields*(this: GD20049GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20049 := jr_str("Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD20049GDNode__initFields;
PROCEDURE GD20049GDNode__init_1__pO*(this: GD20049GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20049GDNode := l_jouter
            GDNode__init_1__hI(this, 20049)
            GD20049GDNode__initFields(this)
END GD20049GDNode__init_1__pO;
PROCEDURE GD20049GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20049GDNode
BEGIN
    GD20049GDNode__clinit()
    NEW(this)
    GD20049GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20049GDNode__new_1__pO;
PROCEDURE (this: GD20049GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20049GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20054__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20094__cGDGameGlobals(this.f_gameGlobals)))
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20049GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20049GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20054__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)))
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20094__cGDGameGlobals(this.f_gameGlobals)), l_index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20049GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20049GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20049GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20054__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)))
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20094__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20049GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20049GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20054__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20094__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20049GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20049GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20054__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20094__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20258GDNode extends GDNode*)
(*jouter GD20258GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20258GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20258GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20258*: Object
  END
VAR
  GD20258GDNode__sinit: BOOLEAN
PROCEDURE GD20258GDNode__clinit*();
BEGIN
    IF GD20258GDNode__sinit THEN RETURN END
    GD20258GDNode__sinit := TRUE
    GDNode__clinit()
END GD20258GDNode__clinit;
PROCEDURE GD20258GDNode__initFields*(this: GD20258GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20258 := jr_str("Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD20258GDNode__initFields;
PROCEDURE GD20258GDNode__init_1__pO*(this: GD20258GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20258GDNode := l_jouter
            GDNode__init_1__hI(this, 20258)
            GD20258GDNode__initFields(this)
END GD20258GDNode__init_1__pO;
PROCEDURE GD20258GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20258GDNode
BEGIN
    GD20258GDNode__clinit()
    NEW(this)
    GD20258GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20258GDNode__new_1__pO;
PROCEDURE (this: GD20258GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20258GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20263__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20282__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20296__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20328__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20258GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20258GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20263__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20282__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20296__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20328__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20258GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20258GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20258GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20263__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20282__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20296__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20328__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20258GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20258GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20263__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20282__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20296__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20328__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20258GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20258GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20263__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20282__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20296__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20328__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20455GDNode extends GDNode*)
(*jouter GD20455GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20455GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20455GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20455*: Object
  END
VAR
  GD20455GDNode__sinit: BOOLEAN
PROCEDURE GD20455GDNode__clinit*();
BEGIN
    IF GD20455GDNode__sinit THEN RETURN END
    GD20455GDNode__sinit := TRUE
    GDNode__clinit()
END GD20455GDNode__clinit;
PROCEDURE GD20455GDNode__initFields*(this: GD20455GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20455 := jr_str("Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD20455GDNode__initFields;
PROCEDURE GD20455GDNode__init_1__pO*(this: GD20455GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20455GDNode := l_jouter
            GDNode__init_1__hI(this, 20455)
            GD20455GDNode__initFields(this)
END GD20455GDNode__init_1__pO;
PROCEDURE GD20455GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20455GDNode
BEGIN
    GD20455GDNode__clinit()
    NEW(this)
    GD20455GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20455GDNode__new_1__pO;
PROCEDURE (this: GD20455GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20455GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20460__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20478__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20455GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20455GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20460__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20478__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20455GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20455GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20455GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20460__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20478__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20455GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20455GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20460__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20478__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20455GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20455GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20460__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20478__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20497GDNode extends GDNode*)
(*jouter GD20497GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20497GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20497GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20497*: Object
  END
VAR
  GD20497GDNode__sinit: BOOLEAN
PROCEDURE GD20497GDNode__clinit*();
BEGIN
    IF GD20497GDNode__sinit THEN RETURN END
    GD20497GDNode__sinit := TRUE
    GDNode__clinit()
END GD20497GDNode__clinit;
PROCEDURE GD20497GDNode__initFields*(this: GD20497GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20497 := jr_str("Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD20497GDNode__initFields;
PROCEDURE GD20497GDNode__init_1__pO*(this: GD20497GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20497GDNode := l_jouter
            GDNode__init_1__hI(this, 20497)
            GD20497GDNode__initFields(this)
END GD20497GDNode__init_1__pO;
PROCEDURE GD20497GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20497GDNode
BEGIN
    GD20497GDNode__clinit()
    NEW(this)
    GD20497GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20497GDNode__new_1__pO;
PROCEDURE (this: GD20497GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20497GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20497GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20497GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20497GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20497GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20497GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20497GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20497GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20497GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20497GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20699GDNode extends GDNode*)
(*jouter GD20699GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20699GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20699GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20699*: Object
  END
VAR
  GD20699GDNode__sinit: BOOLEAN
PROCEDURE GD20699GDNode__clinit*();
BEGIN
    IF GD20699GDNode__sinit THEN RETURN END
    GD20699GDNode__sinit := TRUE
    GDNode__clinit()
END GD20699GDNode__clinit;
PROCEDURE GD20699GDNode__initFields*(this: GD20699GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20699 := jr_str("Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD20699GDNode__initFields;
PROCEDURE GD20699GDNode__init_1__pO*(this: GD20699GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20699GDNode := l_jouter
            GDNode__init_1__hI(this, 20699)
            GD20699GDNode__initFields(this)
END GD20699GDNode__init_1__pO;
PROCEDURE GD20699GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20699GDNode
BEGIN
    GD20699GDNode__clinit()
    NEW(this)
    GD20699GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20699GDNode__new_1__pO;
PROCEDURE (this: GD20699GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20699GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20699GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20699GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20699GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20699GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20699GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20699GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20699GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20699GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20699GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20805GDNode extends GDNode*)
(*jouter GD20805GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20805GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20805GDNode*: Object
    f_nullUtil*: Object
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20805*: Object
  END
VAR
  GD20805GDNode__sinit: BOOLEAN
PROCEDURE GD20805GDNode__clinit*();
BEGIN
    IF GD20805GDNode__sinit THEN RETURN END
    GD20805GDNode__sinit := TRUE
    GDNode__clinit()
END GD20805GDNode__clinit;
PROCEDURE GD20805GDNode__initFields*(this: GD20805GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20805 := jr_str("Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
END GD20805GDNode__initFields;
PROCEDURE GD20805GDNode__init_1__pO*(this: GD20805GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20805GDNode := l_jouter
            GDNode__init_1__hI(this, 20805)
            GD20805GDNode__initFields(this)
END GD20805GDNode__init_1__pO;
PROCEDURE GD20805GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20805GDNode
BEGIN
    GD20805GDNode__clinit()
    NEW(this)
    GD20805GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20805GDNode__new_1__pO;
PROCEDURE (this: GD20805GDNode) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD20805GDNode__super_processStats_0__h(this)
            l_gdGameLayerList := jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD20805GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD20805GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20805GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20805GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN GD20805GDNode__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20805GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_gdGameLayerList: Object
BEGIN
            GD20805GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            l_gdGameLayerList := jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
            GD20805GDNode__u_processList_1__hO(this, l_gdGameLayerList)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD20805GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (this: GD20805GDNode) m_processList_1__pO_rV*(l_gdGameLayerList: Object);
  VAR
    l_UFOGDGameLayer: Object
    l_index: INT32
    l_initialSize: INT32
BEGIN
            
            l_index := 0
            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                l_UFOGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 15, l_UFOGDGameLayer)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20810__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20828__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                    l_index := l_index - 1
                END
                l_index := l_index + 1
            END
END m_processList_1__pO_rV;

(*jclass GD20828GDNode extends GDNode*)
(*jouter GD20828GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20828GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20828GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20828*: Object
  END
VAR
  GD20828GDNode__sinit: BOOLEAN
PROCEDURE GD20828GDNode__clinit*();
BEGIN
    IF GD20828GDNode__sinit THEN RETURN END
    GD20828GDNode__sinit := TRUE
    GDNode__clinit()
END GD20828GDNode__clinit;
PROCEDURE GD20828GDNode__initFields*(this: GD20828GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20828 := jr_str("Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
END GD20828GDNode__initFields;
PROCEDURE GD20828GDNode__init_1__pO*(this: GD20828GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20828GDNode := l_jouter
            GDNode__init_1__hI(this, 20828)
            GD20828GDNode__initFields(this)
END GD20828GDNode__init_1__pO;
PROCEDURE GD20828GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20828GDNode
BEGIN
    GD20828GDNode__clinit()
    NEW(this)
    GD20828GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20828GDNode__new_1__pO;
PROCEDURE (this: GD20828GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20828GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20833__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20847__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20828GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20828GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20833__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20847__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20828GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20828GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20828GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20833__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20847__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20828GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20828GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20833__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20847__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20828GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20828GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20833__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20847__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD20877GDNode extends GDNode*)
(*jouter GD20877GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20877GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD20877GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_20877*: Object
  END
VAR
  GD20877GDNode__sinit: BOOLEAN
PROCEDURE GD20877GDNode__clinit*();
BEGIN
    IF GD20877GDNode__sinit THEN RETURN END
    GD20877GDNode__sinit := TRUE
    GDNode__clinit()
END GD20877GDNode__clinit;
PROCEDURE GD20877GDNode__initFields*(this: GD20877GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20877 := jr_str("Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD20877GDNode__initFields;
PROCEDURE GD20877GDNode__init_1__pO*(this: GD20877GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD20877GDNode := l_jouter
            GDNode__init_1__hI(this, 20877)
            GD20877GDNode__initFields(this)
END GD20877GDNode__init_1__pO;
PROCEDURE GD20877GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD20877GDNode
BEGIN
    GD20877GDNode__clinit()
    NEW(this)
    GD20877GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD20877GDNode__new_1__pO;
PROCEDURE (this: GD20877GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20877GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20882__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20901__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20915__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20929__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20947__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20965__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD20877GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD20877GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20882__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20901__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20915__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20929__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20947__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20965__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD20877GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD20877GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20877GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20882__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20901__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20915__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20929__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20947__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20965__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD20877GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20877GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20882__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20901__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20915__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20929__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20947__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20965__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD20877GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD20877GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20882__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20901__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20915__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20929__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20947__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20965__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD21095GDNode extends GDNode*)
(*jouter GD21095GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD21095GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD21095GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_21095*: Object
  END
VAR
  GD21095GDNode__sinit: BOOLEAN
PROCEDURE GD21095GDNode__clinit*();
BEGIN
    IF GD21095GDNode__sinit THEN RETURN END
    GD21095GDNode__sinit := TRUE
    GDNode__clinit()
END GD21095GDNode__clinit;
PROCEDURE GD21095GDNode__initFields*(this: GD21095GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_21095 := jr_str("Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD21095GDNode__initFields;
PROCEDURE GD21095GDNode__init_1__pO*(this: GD21095GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD21095GDNode := l_jouter
            GDNode__init_1__hI(this, 21095)
            GD21095GDNode__initFields(this)
END GD21095GDNode__init_1__pO;
PROCEDURE GD21095GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD21095GDNode
BEGIN
    GD21095GDNode__clinit()
    NEW(this)
    GD21095GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD21095GDNode__new_1__pO;
PROCEDURE (this: GD21095GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21095GDNode__super_processStats_0__h(this)
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21100__cGDGameGlobals(this.f_gameGlobals)))
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD21095GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD21095GDNode__super_processStats_0__h(this)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21100__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD21095GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD21095GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD21095GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21100__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD21095GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD21095GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21100__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD21095GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21095GDNode__super_processReleasedStats_0__h(this)
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21100__cGDGameGlobals(this.f_gameGlobals)))
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>*: Object
  END
VAR
  GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__sinit: BOOLEAN
PROCEDURE GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__clinit*();
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>BEGIN
    IF GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__sinit THEN RETURN END
    GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__sinit := TRUE
    GDNode__clinit()
END GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__initFields*(this: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> := jr_str("Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
END GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__init_1__pO*(this: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode := l_jouter
            GDNode__init_1__hI(this, </xsl:text><xsl:value-of select="$node21119"/><xsl:text>)
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__initFields(this)
END GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__init_1__pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode
BEGIN
    GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__clinit()
    NEW(this)
    GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__new_1__pO;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__super_processReleasedStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD21267GDNode extends GDNode*)
(*jouter GD21267GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD21267GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD21267GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_21267*: Object
  END
VAR
  GD21267GDNode__sinit: BOOLEAN
PROCEDURE GD21267GDNode__clinit*();
BEGIN
    IF GD21267GDNode__sinit THEN RETURN END
    GD21267GDNode__sinit := TRUE
    GDNode__clinit()
END GD21267GDNode__clinit;
PROCEDURE GD21267GDNode__initFields*(this: GD21267GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_21267 := jr_str("Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD21267GDNode__initFields;
PROCEDURE GD21267GDNode__init_1__pO*(this: GD21267GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD21267GDNode := l_jouter
            GDNode__init_1__hI(this, 21267)
            GD21267GDNode__initFields(this)
END GD21267GDNode__init_1__pO;
PROCEDURE GD21267GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD21267GDNode
BEGIN
    GD21267GDNode__clinit()
    NEW(this)
    GD21267GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD21267GDNode__new_1__pO;
PROCEDURE (this: GD21267GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21267GDNode__super_processStats_0__h(this)
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21272__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21290__cGDGameGlobals(this.f_gameGlobals)))
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD21267GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD21267GDNode__super_processStats_0__h(this)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21272__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21290__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD21267GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD21267GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD21267GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21272__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21290__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD21267GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD21267GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21272__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21290__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD21267GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD21267GDNode__super_processReleasedStats_0__h(this)
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21272__cGDGameGlobals(this.f_gameGlobals)))
            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21290__cGDGameGlobals(this.f_gameGlobals)))
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.builtin*)

(*jclass GD1BuiltIn0GDNodes extends Object*)
TYPE
  GD1BuiltIn0GDNodes* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_gameGlobalsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_gdObjectsFactory*: Object
    f_globals*: Object
    f_imageResources*: Object
    f_NODE_22250*: Object
    f_NODE_22424*: Object
  END
VAR
  GD1BuiltIn0GDNodes__sinit: BOOLEAN
  GD1BuiltIn0GDNodes__sv_instance*: Object
PROCEDURE GD1BuiltIn0GDNodes__sget_instance*(): Object; BEGIN GD1BuiltIn0GDNodes__clinit(); RETURN GD1BuiltIn0GDNodes__sv_instance END GD1BuiltIn0GDNodes__sget_instance;
PROCEDURE GD1BuiltIn0GDNodes__sset_instance*(v: Object): Object; BEGIN GD1BuiltIn0GDNodes__clinit(); GD1BuiltIn0GDNodes__sv_instance := v; RETURN v END GD1BuiltIn0GDNodes__sset_instance;
PROCEDURE GD1BuiltIn0GDNodes__clinit*();
BEGIN
    IF GD1BuiltIn0GDNodes__sinit THEN RETURN END
    GD1BuiltIn0GDNodes__sinit := TRUE
    Object__clinit()
    GD1BuiltIn0GDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1BuiltIn0GDNodes__clinit;
PROCEDURE GD1BuiltIn0GDNodes__initFields*(this: GD1BuiltIn0GDNodes);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_imageResources := GD1SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_NODE_22250 := GD22250GDNode__new_1__hO(this)
    this.f_NODE_22424 := GD22424GDNode__new_1__hO(this)
END GD1BuiltIn0GDNodes__initFields;
PROCEDURE GD1BuiltIn0GDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1BuiltIn0GDNodes__clinit()
        IF (GD1BuiltIn0GDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1BuiltIn0GDNodes__sget_instance() := GD1BuiltIn0GDNodes__new_0__h()
        END
        RETURN jcast_GD1BuiltIn0GDNodes(GD1BuiltIn0GDNodes__sget_instance())
    RETURN NIL
END GD1BuiltIn0GDNodes__s_getInstance_0__p;
PROCEDURE GD1BuiltIn0GDNodes__init_0__p*(this: GD1BuiltIn0GDNodes);
BEGIN
    Object__init_0__h(this)
    GD1BuiltIn0GDNodes__initFields(this)
END GD1BuiltIn0GDNodes__init_0__p;
PROCEDURE GD1BuiltIn0GDNodes__new_0__p*(): Object;
  VAR this: GD1BuiltIn0GDNodes
BEGIN
    GD1BuiltIn0GDNodes__clinit()
    NEW(this)
    GD1BuiltIn0GDNodes__init_0__p(this)
    RETURN this
END GD1BuiltIn0GDNodes__new_0__p;

(*jclass GD22250GDNode extends GDNode*)
(*jouter GD22250GDNode GD1BuiltIn0GDNodes inner*)
TYPE
  GD22250GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD22250GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_22250*: Object
  END
VAR
  GD22250GDNode__sinit: BOOLEAN
PROCEDURE GD22250GDNode__clinit*();
BEGIN
    IF GD22250GDNode__sinit THEN RETURN END
    GD22250GDNode__sinit := TRUE
    GDNode__clinit()
END GD22250GDNode__clinit;
PROCEDURE GD22250GDNode__initFields*(this: GD22250GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_22250 := jr_str("Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD22250GDNode__initFields;
PROCEDURE GD22250GDNode__init_1__pO*(this: GD22250GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD22250GDNode := l_jouter
            GDNode__init_1__hI(this, 22250)
            GD22250GDNode__initFields(this)
END GD22250GDNode__init_1__pO;
PROCEDURE GD22250GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD22250GDNode
BEGIN
    GD22250GDNode__clinit()
    NEW(this)
    GD22250GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD22250GDNode__new_1__pO;
PROCEDURE (this: GD22250GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD22250GDNode__super_processStats_0__h(this)
            IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22255__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22266__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22284__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22302__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22320__cGDGameGlobals(this.f_gameGlobals)))
                jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22338__cGDGameGlobals(this.f_gameGlobals)))
            END
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD22250GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD22250GDNode__super_processStats_0__h(this)
            IF jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22255__cGDGameGlobals(this.f_gameGlobals)), l_index3) THEN
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22266__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22284__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22302__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22320__cGDGameGlobals(this.f_gameGlobals)), l_index3)
                jm_processIndex_1__hI__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22338__cGDGameGlobals(this.f_gameGlobals)), l_index3)
            END
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD22250GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD22250GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD22250GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22255__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22266__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22284__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22302__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22320__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22338__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD22250GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD22250GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22255__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22266__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22284__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22302__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22320__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22338__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD22250GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD22250GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22255__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22266__cGDGameGlobals(this.f_gameGlobals)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22284__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22302__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22320__cGDGameGlobals(this.f_gameGlobals)))
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22338__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

(*jclass GD22424GDNode extends GDNode*)
(*jouter GD22424GDNode GD1BuiltIn0GDNodes inner*)
TYPE
  GD22424GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD22424GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_22424*: Object
  END
VAR
  GD22424GDNode__sinit: BOOLEAN
PROCEDURE GD22424GDNode__clinit*();
BEGIN
    IF GD22424GDNode__sinit THEN RETURN END
    GD22424GDNode__sinit := TRUE
    GDNode__clinit()
END GD22424GDNode__clinit;
PROCEDURE GD22424GDNode__initFields*(this: GD22424GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_22424 := jr_str("Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD22424GDNode__initFields;
PROCEDURE GD22424GDNode__init_1__pO*(this: GD22424GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD22424GDNode := l_jouter
            GDNode__init_1__hI(this, 22424)
            GD22424GDNode__initFields(this)
END GD22424GDNode__init_1__pO;
PROCEDURE GD22424GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD22424GDNode
BEGIN
    GD22424GDNode__clinit()
    NEW(this)
    GD22424GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD22424GDNode__new_1__pO;
PROCEDURE (this: GD22424GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD22424GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD22424GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD22424GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD22424GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD22424GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD22424GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22429__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22440__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD22424GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD22424GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22429__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22440__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD22424GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD22424GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22429__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22440__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.builtin*)

(*jclass GD1BuiltIn1GDNodes extends Object*)
TYPE
  GD1BuiltIn1GDNodes* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_gameGlobalsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_gdObjectsFactory*: Object
    f_globals*: Object
    f_imageResources*: Object
    f_NODE_22357*: Object
    f_NODE_22387*: Object
  END
VAR
  GD1BuiltIn1GDNodes__sinit: BOOLEAN
  GD1BuiltIn1GDNodes__sv_instance*: Object
PROCEDURE GD1BuiltIn1GDNodes__sget_instance*(): Object; BEGIN GD1BuiltIn1GDNodes__clinit(); RETURN GD1BuiltIn1GDNodes__sv_instance END GD1BuiltIn1GDNodes__sget_instance;
PROCEDURE GD1BuiltIn1GDNodes__sset_instance*(v: Object): Object; BEGIN GD1BuiltIn1GDNodes__clinit(); GD1BuiltIn1GDNodes__sv_instance := v; RETURN v END GD1BuiltIn1GDNodes__sset_instance;
PROCEDURE GD1BuiltIn1GDNodes__clinit*();
BEGIN
    IF GD1BuiltIn1GDNodes__sinit THEN RETURN END
    GD1BuiltIn1GDNodes__sinit := TRUE
    Object__clinit()
    GD1BuiltIn1GDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1BuiltIn1GDNodes__clinit;
PROCEDURE GD1BuiltIn1GDNodes__initFields*(this: GD1BuiltIn1GDNodes);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_imageResources := GD1SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_NODE_22357 := GD22357GDNode__new_1__hO(this)
    this.f_NODE_22387 := GD22387GDNode__new_1__hO(this)
END GD1BuiltIn1GDNodes__initFields;
PROCEDURE GD1BuiltIn1GDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1BuiltIn1GDNodes__clinit()
        IF (GD1BuiltIn1GDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1BuiltIn1GDNodes__sget_instance() := GD1BuiltIn1GDNodes__new_0__h()
        END
        RETURN jcast_GD1BuiltIn1GDNodes(GD1BuiltIn1GDNodes__sget_instance())
    RETURN NIL
END GD1BuiltIn1GDNodes__s_getInstance_0__p;
PROCEDURE GD1BuiltIn1GDNodes__init_0__p*(this: GD1BuiltIn1GDNodes);
BEGIN
    Object__init_0__h(this)
    GD1BuiltIn1GDNodes__initFields(this)
END GD1BuiltIn1GDNodes__init_0__p;
PROCEDURE GD1BuiltIn1GDNodes__new_0__p*(): Object;
  VAR this: GD1BuiltIn1GDNodes
BEGIN
    GD1BuiltIn1GDNodes__clinit()
    NEW(this)
    GD1BuiltIn1GDNodes__init_0__p(this)
    RETURN this
END GD1BuiltIn1GDNodes__new_0__p;

(*jclass GD22357GDNode extends GDNode*)
(*jouter GD22357GDNode GD1BuiltIn1GDNodes inner*)
TYPE
  GD22357GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD22357GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD22357GDNode__sinit: BOOLEAN
PROCEDURE GD22357GDNode__clinit*();
BEGIN
    IF GD22357GDNode__sinit THEN RETURN END
    GD22357GDNode__sinit := TRUE
    GDNode__clinit()
END GD22357GDNode__clinit;
PROCEDURE GD22357GDNode__initFields*(this: GD22357GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
END GD22357GDNode__initFields;
PROCEDURE GD22357GDNode__init_1__pO*(this: GD22357GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD22357GDNode := l_jouter
            GDNode__init_1__hI(this, 22357)
            GD22357GDNode__initFields(this)
END GD22357GDNode__init_1__pO;
PROCEDURE GD22357GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD22357GDNode
BEGIN
    GD22357GDNode__clinit()
    NEW(this)
    GD22357GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD22357GDNode__new_1__pO;

(*jclass GD22387GDNode extends GDNode*)
(*jouter GD22387GDNode GD1BuiltIn1GDNodes inner*)
TYPE
  GD22387GDNode* = POINTER TO RECORD (GDNode)
    f_jouter_GD22387GDNode*: Object
    f_nullUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_EVENT_AS_STRING_22387*: Object
  END
VAR
  GD22387GDNode__sinit: BOOLEAN
PROCEDURE GD22387GDNode__clinit*();
BEGIN
    IF GD22387GDNode__sinit THEN RETURN END
    GD22387GDNode__sinit := TRUE
    GDNode__clinit()
END GD22387GDNode__clinit;
PROCEDURE GD22387GDNode__initFields*(this: GD22387GDNode);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_22387 := jr_str("Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
END GD22387GDNode__initFields;
PROCEDURE GD22387GDNode__init_1__pO*(this: GD22387GDNode; l_jouter: Object);
BEGIN
    this.f_jouter_GD22387GDNode := l_jouter
            GDNode__init_1__hI(this, 22387)
            GD22387GDNode__initFields(this)
END GD22387GDNode__init_1__pO;
PROCEDURE GD22387GDNode__new_1__pO*(l_jouter: Object): Object;
  VAR this: GD22387GDNode
BEGIN
    GD22387GDNode__clinit()
    NEW(this)
    GD22387GDNode__init_1__pO(this, l_jouter)
    RETURN this
END GD22387GDNode__new_1__pO;
PROCEDURE (this: GD22387GDNode) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
            GD22387GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD22387GDNode) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
BEGIN
            GD22387GDNode__super_processStats_0__h(this)
            RETURN TRUE
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD22387GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD22387GDNode) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD22387GDNode__super_processMotionStats_1__hO(this, l_motionGestureEvent)
            IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22392__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22406__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
            END
            RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD22387GDNode) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD22387GDNode__super_processGDStats_1__hAO(this, l_gameLayerArray)
            IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22392__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22406__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
            END
            RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD22387GDNode) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
            GD22387GDNode__super_processReleasedStats_0__h(this)
            IF jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22392__cGDGameGlobals(this.f_gameGlobals))) THEN
                jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22406__cGDGameGlobals(this.f_gameGlobals)))
                RETURN TRUE
            END
            RETURN FALSE
    RETURN FALSE
END m_processReleased_0__p_rZ;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
