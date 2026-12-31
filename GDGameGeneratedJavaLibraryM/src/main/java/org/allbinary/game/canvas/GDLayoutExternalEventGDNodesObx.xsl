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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD0SpecialAnimationExternalEventGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationExternalEventGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationExternalEventGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationExternalEventGDNodes__clinit(); RETURN GD0SpecialAnimationExternalEventGDNodes__sv_instance END GD0SpecialAnimationExternalEventGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalEventGDNodes__clinit(); GD0SpecialAnimationExternalEventGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationExternalEventGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationExternalEventGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationExternalEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationExternalEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationExternalEventGDNodes__clinit;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes__initFields*(this: GD0SpecialAnimationExternalEventGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD0SpecialAnimationExternalEventGDNodes__initFields;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationExternalEventGDNodes__clinit()
        IF (GD0SpecialAnimationExternalEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationExternalEventGDNodes__sget_instance() := GD0SpecialAnimationExternalEventGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationExternalEventGDNodes(GD0SpecialAnimationExternalEventGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationExternalEventGDNodes__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes__init_0__p*(this: GD0SpecialAnimationExternalEventGDNodes);
  VAR
    l_e: Object
    jres_N88209: JAny
    jexc_N88209: Object
    jtbrk_N88209: BOOLEAN
    jtcont_N88209: BOOLEAN
  PROCEDURE jtry_N88209();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N88209;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationExternalEventGDNodes__initFields(this)
        jtbrk_N88209 := FALSE; jtcont_N88209 := FALSE; jres_N88209 := NIL
        PCALL(jres_N88209, jtry_N88209)
        IF jres_N88209 # NIL THEN
            jexc_N88209 := jr_excObj(jres_N88209)
            IF jisa_Exception(jexc_N88209) THEN
                l_e := jexc_N88209
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N88209)
            END
        END
END GD0SpecialAnimationExternalEventGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationExternalEventGDNodes
BEGIN
    GD0SpecialAnimationExternalEventGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationExternalEventGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationExternalEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
  END
VAR
  GD1SpecialAnimationExternalEventGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationExternalEventGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationExternalEventGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationExternalEventGDNodes__clinit(); RETURN GD1SpecialAnimationExternalEventGDNodes__sv_instance END GD1SpecialAnimationExternalEventGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalEventGDNodes__clinit(); GD1SpecialAnimationExternalEventGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationExternalEventGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationExternalEventGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationExternalEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationExternalEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationExternalEventGDNodes__clinit;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes__initFields*(this: GD1SpecialAnimationExternalEventGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
END GD1SpecialAnimationExternalEventGDNodes__initFields;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationExternalEventGDNodes__clinit()
        IF (GD1SpecialAnimationExternalEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationExternalEventGDNodes__sget_instance() := GD1SpecialAnimationExternalEventGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationExternalEventGDNodes(GD1SpecialAnimationExternalEventGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationExternalEventGDNodes__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes__init_0__p*(this: GD1SpecialAnimationExternalEventGDNodes);
  VAR
    l_e: Object
    jres_N87520: JAny
    jexc_N87520: Object
    jtbrk_N87520: BOOLEAN
    jtcont_N87520: BOOLEAN
  PROCEDURE jtry_N87520();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N87520;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationExternalEventGDNodes__initFields(this)
        jtbrk_N87520 := FALSE; jtcont_N87520 := FALSE; jres_N87520 := NIL
        PCALL(jres_N87520, jtry_N87520)
        IF jres_N87520 # NIL THEN
            jexc_N87520 := jr_excObj(jres_N87520)
            IF jisa_Exception(jexc_N87520) THEN
                l_e := jexc_N87520
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N87520)
            END
        END
END GD1SpecialAnimationExternalEventGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationExternalEventGDNodes
BEGIN
    GD1SpecialAnimationExternalEventGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationExternalEventGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationExternalEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
