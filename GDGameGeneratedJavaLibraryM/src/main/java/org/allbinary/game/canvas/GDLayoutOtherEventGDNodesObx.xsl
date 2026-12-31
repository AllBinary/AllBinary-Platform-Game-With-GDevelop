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
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationOtherEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationOtherEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_objectStrings*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
  END
VAR
  GD0SpecialAnimationOtherEventGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationOtherEventGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationOtherEventGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationOtherEventGDNodes__clinit(); RETURN GD0SpecialAnimationOtherEventGDNodes__sv_instance END GD0SpecialAnimationOtherEventGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationOtherEventGDNodes__clinit(); GD0SpecialAnimationOtherEventGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationOtherEventGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationOtherEventGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationOtherEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationOtherEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationOtherEventGDNodes__clinit;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes__initFields*(this: GD0SpecialAnimationOtherEventGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD0SpecialAnimationGDResources__s_getInstance_0__h()
END GD0SpecialAnimationOtherEventGDNodes__initFields;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationOtherEventGDNodes__clinit()
        IF (GD0SpecialAnimationOtherEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationOtherEventGDNodes__sget_instance() := GD0SpecialAnimationOtherEventGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationOtherEventGDNodes(GD0SpecialAnimationOtherEventGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationOtherEventGDNodes__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes__init_0__p*(this: GD0SpecialAnimationOtherEventGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_e: Object
    jres_N111252: JAny
    jexc_N111252: Object
    jtbrk_N111252: BOOLEAN
    jtcont_N111252: BOOLEAN
  PROCEDURE jtry_N111252();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17688__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17688")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17688__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17688__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17722__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17722")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17722__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17722__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17773__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17773")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17773__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17773__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17831__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17831")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17831__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17831__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17859__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17859")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17859__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17859__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17910__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17910")))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17910__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17910__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17956__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17956")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17956__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17956__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17979__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17979")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17979__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17979__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18127__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18127")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18127__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18127__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18188__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18188")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18188__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18188__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18241__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18241")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18241__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18241__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18301__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18301")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18301__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18301__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18375__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18375")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18375__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18375__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18397__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18397")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18397__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18397__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18456__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18456")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18456__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18456__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18551__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18551")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18551__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18551__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18610__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18610")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18610__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18610__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18701__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18701")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18701__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18701__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18711__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18711")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18711__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18711__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18770__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18770")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18770__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18770__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18890__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18890")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18890__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18890__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18965__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18965")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18965__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18965__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18970__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18970")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18970__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18970__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19029__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19029")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19029__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19029__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19072__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19072")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19072__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19072__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19166__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19166")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19166__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19166__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19236__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19236")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19236__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19236__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19296__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19296")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19296__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19296__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19356__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19356")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19356__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19356__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19416__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19416")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19416__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19416__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19476__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19476")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19476__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19476__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19559__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19559")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19559__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19559__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19652__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19652")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19652__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19652__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19676__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19676")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19676__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19676__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19719__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19719")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19719__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19719__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19743__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19743")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19743__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19743__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19786__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19786")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19786__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19786__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19810__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19810")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19810__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19810__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19883__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19883")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19883__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19883__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19906__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19906")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19906__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19906__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19925__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19925")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19925__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19925__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19968__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19968")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19968__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19968__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19987__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19987")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19987__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19987__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20030__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20030")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20030__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20030__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20049__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20049")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20049__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20049__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20121__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20121")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20121__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20121__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20144__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20144")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20144__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20144__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20258__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20258")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20258__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20258__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20354__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20354")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20354__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20354__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20432__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20432")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20432__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20432__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20455__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20455")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20455__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20455__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20497__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20497")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20497__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20497__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20520__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20520")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20520__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20520__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20543__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20543")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20543__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20543__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20603__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20603")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20603__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20603__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20699__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20699")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20699__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20699__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20722__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20722")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20722__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20722__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20744__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20744")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20744__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20744__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20805__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20805")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20805__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20805__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20828__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20828")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20828__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20828__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20877__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20877")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20877__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20877__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20991__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20991")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20991__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20991__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21014__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21014")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21014__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21014__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21072__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21072")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21072__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21072__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21095__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21095")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21095__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21095__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21172__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21172")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21172__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21172__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21241__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21241")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21241__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21241__cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21267__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21267")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21267__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21267__cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes__s_getInstance_0__h()))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N111252;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationOtherEventGDNodes__initFields(this)
        jtbrk_N111252 := FALSE; jtcont_N111252 := FALSE; jres_N111252 := NIL
        PCALL(jres_N111252, jtry_N111252)
        IF jres_N111252 # NIL THEN
            jexc_N111252 := jr_excObj(jres_N111252)
            IF jisa_Exception(jexc_N111252) THEN
                l_e := jexc_N111252
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N111252)
            END
        END
END GD0SpecialAnimationOtherEventGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationOtherEventGDNodes
BEGIN
    GD0SpecialAnimationOtherEventGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationOtherEventGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationOtherEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationOtherEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationOtherEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_objectStrings*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
  END
VAR
  GD1SpecialAnimationOtherEventGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationOtherEventGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationOtherEventGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationOtherEventGDNodes__clinit(); RETURN GD1SpecialAnimationOtherEventGDNodes__sv_instance END GD1SpecialAnimationOtherEventGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationOtherEventGDNodes__clinit(); GD1SpecialAnimationOtherEventGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationOtherEventGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationOtherEventGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationOtherEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationOtherEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationOtherEventGDNodes__clinit;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes__initFields*(this: GD1SpecialAnimationOtherEventGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD1SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD1SpecialAnimationGDResources__s_getInstance_0__h()
END GD1SpecialAnimationOtherEventGDNodes__initFields;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationOtherEventGDNodes__clinit()
        IF (GD1SpecialAnimationOtherEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationOtherEventGDNodes__sget_instance() := GD1SpecialAnimationOtherEventGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationOtherEventGDNodes(GD1SpecialAnimationOtherEventGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationOtherEventGDNodes__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes__init_0__p*(this: GD1SpecialAnimationOtherEventGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_e: Object
    jres_N100866: JAny
    jexc_N100866: Object
    jtbrk_N100866: BOOLEAN
    jtcont_N100866: BOOLEAN
  PROCEDURE jtry_N100866();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22250__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22250")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22250__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22250__cGD1BuiltIn0GDNodes(GD1BuiltIn0GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22387__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22387")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22387__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22387__cGD1BuiltIn1GDNodes(GD1BuiltIn1GDNodes__s_getInstance_0__h()))
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22424__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22424")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22424__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22424__cGD1BuiltIn0GDNodes(GD1BuiltIn0GDNodes__s_getInstance_0__h()))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N100866;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationOtherEventGDNodes__initFields(this)
        jtbrk_N100866 := FALSE; jtcont_N100866 := FALSE; jres_N100866 := NIL
        PCALL(jres_N100866, jtry_N100866)
        IF jres_N100866 # NIL THEN
            jexc_N100866 := jr_excObj(jres_N100866)
            IF jisa_Exception(jexc_N100866) THEN
                l_e := jexc_N100866
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N100866)
            END
        END
END GD1SpecialAnimationOtherEventGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationOtherEventGDNodes
BEGIN
    GD1SpecialAnimationOtherEventGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationOtherEventGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationOtherEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
