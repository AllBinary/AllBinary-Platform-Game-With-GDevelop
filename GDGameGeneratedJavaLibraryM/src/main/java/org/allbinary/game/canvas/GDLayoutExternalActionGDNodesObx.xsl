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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalActionGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalActionGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_abeClientInformation*: Object
  END
VAR
  GD0SpecialAnimationExternalActionGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationExternalActionGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationExternalActionGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationExternalActionGDNodes__clinit(); RETURN GD0SpecialAnimationExternalActionGDNodes__sv_instance END GD0SpecialAnimationExternalActionGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalActionGDNodes__clinit(); GD0SpecialAnimationExternalActionGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationExternalActionGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationExternalActionGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationExternalActionGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationExternalActionGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationExternalActionGDNodes__clinit;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes__initFields*(this: GD0SpecialAnimationExternalActionGDNodes);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_abeClientInformation := jcast_AbeClientInformationInterface(GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION())
END GD0SpecialAnimationExternalActionGDNodes__initFields;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationExternalActionGDNodes__clinit()
        IF (GD0SpecialAnimationExternalActionGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationExternalActionGDNodes__sget_instance() := GD0SpecialAnimationExternalActionGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationExternalActionGDNodes(GD0SpecialAnimationExternalActionGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationExternalActionGDNodes__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes__init_0__p*(this: GD0SpecialAnimationExternalActionGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_e: Object
    jres_N94432: JAny
    jexc_N94432: Object
    jtbrk_N94432: BOOLEAN
    jtcont_N94432: BOOLEAN
  PROCEDURE jtry_N94432();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N94432;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationExternalActionGDNodes__initFields(this)
        jtbrk_N94432 := FALSE; jtcont_N94432 := FALSE; jres_N94432 := NIL
        PCALL(jres_N94432, jtry_N94432)
        IF jres_N94432 # NIL THEN
            jexc_N94432 := jr_excObj(jres_N94432)
            IF jisa_Exception(jexc_N94432) THEN
                l_e := jexc_N94432
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N94432)
            END
        END
END GD0SpecialAnimationExternalActionGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationExternalActionGDNodes
BEGIN
    GD0SpecialAnimationExternalActionGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationExternalActionGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationExternalActionGDNodes__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalActionGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalActionGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_abeClientInformation*: Object
  END
VAR
  GD1SpecialAnimationExternalActionGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationExternalActionGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationExternalActionGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationExternalActionGDNodes__clinit(); RETURN GD1SpecialAnimationExternalActionGDNodes__sv_instance END GD1SpecialAnimationExternalActionGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalActionGDNodes__clinit(); GD1SpecialAnimationExternalActionGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationExternalActionGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationExternalActionGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationExternalActionGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationExternalActionGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationExternalActionGDNodes__clinit;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes__initFields*(this: GD1SpecialAnimationExternalActionGDNodes);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_abeClientInformation := jcast_AbeClientInformationInterface(GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION())
END GD1SpecialAnimationExternalActionGDNodes__initFields;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationExternalActionGDNodes__clinit()
        IF (GD1SpecialAnimationExternalActionGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationExternalActionGDNodes__sget_instance() := GD1SpecialAnimationExternalActionGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationExternalActionGDNodes(GD1SpecialAnimationExternalActionGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationExternalActionGDNodes__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes__init_0__p*(this: GD1SpecialAnimationExternalActionGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_e: Object
    jres_N94432: JAny
    jexc_N94432: Object
    jtbrk_N94432: BOOLEAN
    jtcont_N94432: BOOLEAN
  PROCEDURE jtry_N94432();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N94432;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationExternalActionGDNodes__initFields(this)
        jtbrk_N94432 := FALSE; jtcont_N94432 := FALSE; jres_N94432 := NIL
        PCALL(jres_N94432, jtry_N94432)
        IF jres_N94432 # NIL THEN
            jexc_N94432 := jr_excObj(jres_N94432)
            IF jisa_Exception(jexc_N94432) THEN
                l_e := jexc_N94432
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N94432)
            END
        END
END GD1SpecialAnimationExternalActionGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationExternalActionGDNodes
BEGIN
    GD1SpecialAnimationExternalActionGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationExternalActionGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationExternalActionGDNodes__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
