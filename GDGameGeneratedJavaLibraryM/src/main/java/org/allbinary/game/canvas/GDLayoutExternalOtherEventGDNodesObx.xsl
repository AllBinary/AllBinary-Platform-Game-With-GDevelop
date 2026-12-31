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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalOtherEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalOtherEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_objectStrings*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
  END
VAR
  GD0SpecialAnimationExternalOtherEventGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationExternalOtherEventGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationExternalOtherEventGDNodes__clinit(); RETURN GD0SpecialAnimationExternalOtherEventGDNodes__sv_instance END GD0SpecialAnimationExternalOtherEventGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalOtherEventGDNodes__clinit(); GD0SpecialAnimationExternalOtherEventGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationExternalOtherEventGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationExternalOtherEventGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationExternalOtherEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationExternalOtherEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationExternalOtherEventGDNodes__clinit;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes__initFields*(this: GD0SpecialAnimationExternalOtherEventGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD0SpecialAnimationGDResources__s_getInstance_0__h()
END GD0SpecialAnimationExternalOtherEventGDNodes__initFields;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationExternalOtherEventGDNodes__clinit()
        IF (GD0SpecialAnimationExternalOtherEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationExternalOtherEventGDNodes__sget_instance() := GD0SpecialAnimationExternalOtherEventGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationExternalOtherEventGDNodes(GD0SpecialAnimationExternalOtherEventGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes__init_0__p*(this: GD0SpecialAnimationExternalOtherEventGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_e: Object
    jres_N102067: JAny
    jexc_N102067: Object
    jtbrk_N102067: BOOLEAN
    jtcont_N102067: BOOLEAN
  PROCEDURE jtry_N102067();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N102067;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationExternalOtherEventGDNodes__initFields(this)
        jtbrk_N102067 := FALSE; jtcont_N102067 := FALSE; jres_N102067 := NIL
        PCALL(jres_N102067, jtry_N102067)
        IF jres_N102067 # NIL THEN
            jexc_N102067 := jr_excObj(jres_N102067)
            IF jisa_Exception(jexc_N102067) THEN
                l_e := jexc_N102067
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N102067)
            END
        END
END GD0SpecialAnimationExternalOtherEventGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationExternalOtherEventGDNodes
BEGIN
    GD0SpecialAnimationExternalOtherEventGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationExternalOtherEventGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationExternalOtherEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalOtherEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalOtherEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_objectStrings*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
  END
VAR
  GD1SpecialAnimationExternalOtherEventGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationExternalOtherEventGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationExternalOtherEventGDNodes__clinit(); RETURN GD1SpecialAnimationExternalOtherEventGDNodes__sv_instance END GD1SpecialAnimationExternalOtherEventGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalOtherEventGDNodes__clinit(); GD1SpecialAnimationExternalOtherEventGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationExternalOtherEventGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationExternalOtherEventGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationExternalOtherEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationExternalOtherEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationExternalOtherEventGDNodes__clinit;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes__initFields*(this: GD1SpecialAnimationExternalOtherEventGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD1SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD1SpecialAnimationGDResources__s_getInstance_0__h()
END GD1SpecialAnimationExternalOtherEventGDNodes__initFields;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationExternalOtherEventGDNodes__clinit()
        IF (GD1SpecialAnimationExternalOtherEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationExternalOtherEventGDNodes__sget_instance() := GD1SpecialAnimationExternalOtherEventGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationExternalOtherEventGDNodes(GD1SpecialAnimationExternalOtherEventGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes__init_0__p*(this: GD1SpecialAnimationExternalOtherEventGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_e: Object
    jres_N100458: JAny
    jexc_N100458: Object
    jtbrk_N100458: BOOLEAN
    jtcont_N100458: BOOLEAN
  PROCEDURE jtry_N100458();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N100458;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationExternalOtherEventGDNodes__initFields(this)
        jtbrk_N100458 := FALSE; jtcont_N100458 := FALSE; jres_N100458 := NIL
        PCALL(jres_N100458, jtry_N100458)
        IF jres_N100458 # NIL THEN
            jexc_N100458 := jr_excObj(jres_N100458)
            IF jisa_Exception(jexc_N100458) THEN
                l_e := jexc_N100458
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N100458)
            END
        END
END GD1SpecialAnimationExternalOtherEventGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationExternalOtherEventGDNodes
BEGIN
    GD1SpecialAnimationExternalOtherEventGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationExternalOtherEventGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationExternalOtherEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
