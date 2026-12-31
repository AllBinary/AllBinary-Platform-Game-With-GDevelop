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
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationActionGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationActionGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_abeClientInformation*: Object
  END
VAR
  GD0SpecialAnimationActionGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationActionGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationActionGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationActionGDNodes__clinit(); RETURN GD0SpecialAnimationActionGDNodes__sv_instance END GD0SpecialAnimationActionGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationActionGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationActionGDNodes__clinit(); GD0SpecialAnimationActionGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationActionGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationActionGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationActionGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationActionGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationActionGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationActionGDNodes__clinit;
PROCEDURE GD0SpecialAnimationActionGDNodes__initFields*(this: GD0SpecialAnimationActionGDNodes);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_abeClientInformation := jcast_AbeClientInformationInterface(GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION())
END GD0SpecialAnimationActionGDNodes__initFields;
PROCEDURE GD0SpecialAnimationActionGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationActionGDNodes__clinit()
        IF (GD0SpecialAnimationActionGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationActionGDNodes__sget_instance() := GD0SpecialAnimationActionGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationActionGDNodes(GD0SpecialAnimationActionGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationActionGDNodes__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationActionGDNodes__init_0__p*(this: GD0SpecialAnimationActionGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_globalImageResources: Object
    l_e: Object
    jres_N137909: JAny
    jexc_N137909: Object
    jtbrk_N137909: BOOLEAN
    jtcont_N137909: BOOLEAN
  PROCEDURE jtry_N137909();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_globalImageResources := GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0__h()
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17634__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17634")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17634__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17634__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17699__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17699")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17699__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17699__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17727__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17727")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17727__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17727__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17748__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17748")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17748__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17748__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17778__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17778")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17778__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17778__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17864__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17864")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17864__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17864__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17885__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17885")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17885__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17885__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17915__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17915")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17915__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17915__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17933__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17933")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17933__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17933__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18027__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18027")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18027__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18027__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18045")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18045__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18067__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18067")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18067__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18067__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18085")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18085__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18107__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18107")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18107__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18107__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18132__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18132")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18132__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18132__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18150__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18150")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18150__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18150__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18168__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18168")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18168__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18168__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18264__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18264")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18264__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18264__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18282__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18282")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18282__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18282__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18324__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18324")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18324__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18324__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18338__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18338")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18338__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18338__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18350__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18350")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18350__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18350__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18362__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18362")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18362__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18362__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18402__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18402")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18402__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18402__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18420__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18420")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18420__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18420__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18438__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18438")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18438__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18438__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18506__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18506")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18506__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18506__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18528__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18528")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18528__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18528__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18574__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18574")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18574__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18574__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18592__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18592")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18592__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18592__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18660__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18660")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18660__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18660__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18682__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18682")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18682__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18682__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18716__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18716")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18716__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18716__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18734__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18734")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18734__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18734__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18752__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18752")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18752__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18752__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18842__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18842")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18842__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18842__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18860__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18860")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18860__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18860__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18895__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18895")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18895__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18895__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18909__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18909")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18909__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18909__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18993__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18993")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18993__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18993__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19011__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19011")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19011__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19011__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19052__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19052")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19052__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19052__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19095__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19095")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19095__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19095__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19113__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19113")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19113__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19113__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19190__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19190")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19190__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19190__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19259__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19259")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19259__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19259__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19277__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19277")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19277__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19277__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19319__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19319")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19319__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19319__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19337__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19337")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19337__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19337__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19379__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19379")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19379__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19379__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19397__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19397")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19397__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19397__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19439__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19439")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19439__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19439__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19457__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19457")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19457__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19457__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19499__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19499")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19499__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19499__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19517__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19517")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19517__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19517__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19578__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19578")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19578__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19578__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19592__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19592")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19592__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19592__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19606__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19606")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19606__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19606__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19620__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19620")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19620__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19620__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19634__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19634")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19634__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19634__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19699__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19699")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19699__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19699__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19833")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19833__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19855__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19855")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19855__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19855__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19948__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19948")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19948__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19948__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20010__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20010")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20010__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20010__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20072")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20072__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20094__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20094")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20094__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20094__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20168__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20168")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20168__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20168__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20182__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20182")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20182__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20182__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20196__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20196")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20196__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20196__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20232__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20232")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20232__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20232__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20282__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20282")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20282__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20282__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20296__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20296")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20296__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20296__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20328__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20328")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20328__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20328__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20378__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20378")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20378__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20378__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20392__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20392")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20392__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20392__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20406__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20406")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20406__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20406__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20437__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20437")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20437__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20437__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20478__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20478")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20478__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20478__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20525__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20525")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20525__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20525__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20566__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20566")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20566__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20566__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20580__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20580")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20580__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20580__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20627__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20627")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20627__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20627__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20641__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20641")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20641__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20641__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20655__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20655")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20655__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20655__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20673__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20673")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20673__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20673__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20767")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20767__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20789__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20789")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20789__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20789__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20810__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20810")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20810__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20810__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20847__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20847")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20847__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20847__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20901__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20901")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20901__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20901__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20915__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20915")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20915__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20915__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20929__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20929")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20929__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20929__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20947__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20947")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20947__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20947__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20965__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20965")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20965__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20965__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21037__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21037")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21037__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21037__cGD0Action1GDNodes(GD0Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21100__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21100")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21100__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21100__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21224__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21224")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21224__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21224__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21272__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21272")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21272__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21272__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21290__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21290")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21290__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21290__cGD0Action0GDNodes(GD0Action0GDNodes__s_getInstance_0__h()))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N137909;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationActionGDNodes__initFields(this)
        jtbrk_N137909 := FALSE; jtcont_N137909 := FALSE; jres_N137909 := NIL
        PCALL(jres_N137909, jtry_N137909)
        IF jres_N137909 # NIL THEN
            jexc_N137909 := jr_excObj(jres_N137909)
            IF jisa_Exception(jexc_N137909) THEN
                l_e := jexc_N137909
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N137909)
            END
        END
END GD0SpecialAnimationActionGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationActionGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationActionGDNodes
BEGIN
    GD0SpecialAnimationActionGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationActionGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationActionGDNodes__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationActionGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationActionGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_abeClientInformation*: Object
  END
VAR
  GD1SpecialAnimationActionGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationActionGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationActionGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationActionGDNodes__clinit(); RETURN GD1SpecialAnimationActionGDNodes__sv_instance END GD1SpecialAnimationActionGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationActionGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationActionGDNodes__clinit(); GD1SpecialAnimationActionGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationActionGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationActionGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationActionGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationActionGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationActionGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationActionGDNodes__clinit;
PROCEDURE GD1SpecialAnimationActionGDNodes__initFields*(this: GD1SpecialAnimationActionGDNodes);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_abeClientInformation := jcast_AbeClientInformationInterface(GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION())
END GD1SpecialAnimationActionGDNodes__initFields;
PROCEDURE GD1SpecialAnimationActionGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationActionGDNodes__clinit()
        IF (GD1SpecialAnimationActionGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationActionGDNodes__sget_instance() := GD1SpecialAnimationActionGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationActionGDNodes(GD1SpecialAnimationActionGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationActionGDNodes__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationActionGDNodes__init_0__p*(this: GD1SpecialAnimationActionGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_globalImageResources: Object
    l_e: Object
    jres_N111742: JAny
    jexc_N111742: Object
    jtbrk_N111742: BOOLEAN
    jtcont_N111742: BOOLEAN
  PROCEDURE jtry_N111742();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            l_globalImageResources := GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0__h()
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22266__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22266")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22266__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22266__cGD1Action1GDNodes(GD1Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22284__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22284")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22284__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22284__cGD1Action0GDNodes(GD1Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22302__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22302")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22302__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22302__cGD1Action0GDNodes(GD1Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22320__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22320")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22320__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22320__cGD1Action0GDNodes(GD1Action0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22338__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22338")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22338__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22338__cGD1Action1GDNodes(GD1Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22406__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22406")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22406__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22406__cGD1Action1GDNodes(GD1Action1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22440__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22440")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22440__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22440__cGD1Action0GDNodes(GD1Action0GDNodes__s_getInstance_0__h()))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N111742;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationActionGDNodes__initFields(this)
        jtbrk_N111742 := FALSE; jtcont_N111742 := FALSE; jres_N111742 := NIL
        PCALL(jres_N111742, jtry_N111742)
        IF jres_N111742 # NIL THEN
            jexc_N111742 := jr_excObj(jres_N111742)
            IF jisa_Exception(jexc_N111742) THEN
                l_e := jexc_N111742
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N111742)
            END
        END
END GD1SpecialAnimationActionGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationActionGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationActionGDNodes
BEGIN
    GD1SpecialAnimationActionGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationActionGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationActionGDNodes__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
