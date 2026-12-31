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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDExtensionGDNodes extends SpecialAnimation*)
TYPE
  GDExtensionGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdNodeStatsFactory*: Object
  END
VAR
  GDExtensionGDNodes__sinit: BOOLEAN
  GDExtensionGDNodes__sv_instance*: Object
PROCEDURE GDExtensionGDNodes__sget_instance*(): Object; BEGIN GDExtensionGDNodes__clinit(); RETURN GDExtensionGDNodes__sv_instance END GDExtensionGDNodes__sget_instance;
PROCEDURE GDExtensionGDNodes__sset_instance*(v: Object): Object; BEGIN GDExtensionGDNodes__clinit(); GDExtensionGDNodes__sv_instance := v; RETURN v END GDExtensionGDNodes__sset_instance;
PROCEDURE GDExtensionGDNodes__clinit*();
BEGIN
    IF GDExtensionGDNodes__sinit THEN RETURN END
    GDExtensionGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GDExtensionGDNodes__sv_instance := GDExtensionGDNodes__new_0__h()
END GDExtensionGDNodes__clinit;
PROCEDURE GDExtensionGDNodes__initFields*(this: GDExtensionGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
END GDExtensionGDNodes__initFields;
PROCEDURE GDExtensionGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GDExtensionGDNodes__clinit()
        RETURN GDExtensionGDNodes__sget_instance()
    RETURN NIL
END GDExtensionGDNodes__s_getInstance_0__p;
PROCEDURE GDExtensionGDNodes__init_0__p*(this: GDExtensionGDNodes);
  VAR
    l_e: Object
    jres_N92495: JAny
    jexc_N92495: Object
    jtbrk_N92495: BOOLEAN
    jtcont_N92495: BOOLEAN
  PROCEDURE jtry_N92495();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N92495;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GDExtensionGDNodes__initFields(this)
        jtbrk_N92495 := FALSE; jtcont_N92495 := FALSE; jres_N92495 := NIL
        PCALL(jres_N92495, jtry_N92495)
        IF jres_N92495 # NIL THEN
            jexc_N92495 := jr_excObj(jres_N92495)
            IF jisa_Exception(jexc_N92495) THEN
                l_e := jexc_N92495
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N92495)
            END
        END
END GDExtensionGDNodes__init_0__p;
PROCEDURE GDExtensionGDNodes__new_0__p*(): Object;
  VAR this: GDExtensionGDNodes
BEGIN
    GDExtensionGDNodes__clinit()
    NEW(this)
    GDExtensionGDNodes__init_0__p(this)
    RETURN this
END GDExtensionGDNodes__new_0__p;
PROCEDURE (this: GDExtensionGDNodes) m_mod_2__pII_rI*(l_value: INT32; l_mod: INT32): INT32;
BEGIN
        RETURN jr_irem(l_value, l_mod)
    RETURN 0
END m_mod_2__pII_rI;
PROCEDURE (this: GDExtensionGDNodes) m_round_1__pI_rI*(l_value: INT32): INT32;
BEGIN
        RETURN l_value
    RETURN 0
END m_round_1__pI_rI;
PROCEDURE (this: GDExtensionGDNodes) m_round_1__pJ_rJ*(l_value_j1: INT64): INT64;
BEGIN
        RETURN l_value_j1
    RETURN 0
END m_round_1__pJ_rJ;
PROCEDURE (this: GDExtensionGDNodes) m_round_1__pF_rF*(l_value_j2: REAL): REAL;
BEGIN
        RETURN jr_d2f(Math__s_round_1__hF(l_value_j2))
    RETURN 0.0S0
END m_round_1__pF_rF;
PROCEDURE (this: GDExtensionGDNodes) m_GetArgumentAsNumber_1__pI_rI*(l_value: INT32): INT32;
BEGIN
        RETURN l_value
    RETURN 0
END m_GetArgumentAsNumber_1__pI_rI;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
