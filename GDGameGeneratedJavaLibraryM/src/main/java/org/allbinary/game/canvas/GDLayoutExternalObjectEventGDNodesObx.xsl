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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalObjectEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalObjectEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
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
  END
VAR
  GD0SpecialAnimationExternalObjectEventGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationExternalObjectEventGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationExternalObjectEventGDNodes__clinit(); RETURN GD0SpecialAnimationExternalObjectEventGDNodes__sv_instance END GD0SpecialAnimationExternalObjectEventGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalObjectEventGDNodes__clinit(); GD0SpecialAnimationExternalObjectEventGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationExternalObjectEventGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationExternalObjectEventGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationExternalObjectEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationExternalObjectEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationExternalObjectEventGDNodes__clinit;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes__initFields*(this: GD0SpecialAnimationExternalObjectEventGDNodes);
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
END GD0SpecialAnimationExternalObjectEventGDNodes__initFields;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationExternalObjectEventGDNodes__clinit()
        IF (GD0SpecialAnimationExternalObjectEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationExternalObjectEventGDNodes__sget_instance() := GD0SpecialAnimationExternalObjectEventGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationExternalObjectEventGDNodes(GD0SpecialAnimationExternalObjectEventGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes__init_0__p*(this: GD0SpecialAnimationExternalObjectEventGDNodes);
  VAR
    l_e: Object
    jres_N88616: JAny
    jexc_N88616: Object
    jtbrk_N88616: BOOLEAN
    jtcont_N88616: BOOLEAN
  PROCEDURE jtry_N88616();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N88616;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationExternalObjectEventGDNodes__initFields(this)
        jtbrk_N88616 := FALSE; jtcont_N88616 := FALSE; jres_N88616 := NIL
        PCALL(jres_N88616, jtry_N88616)
        IF jres_N88616 # NIL THEN
            jexc_N88616 := jr_excObj(jres_N88616)
            IF jisa_Exception(jexc_N88616) THEN
                l_e := jexc_N88616
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N88616)
            END
        END
END GD0SpecialAnimationExternalObjectEventGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationExternalObjectEventGDNodes
BEGIN
    GD0SpecialAnimationExternalObjectEventGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationExternalObjectEventGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationExternalObjectEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalObjectEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalObjectEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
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
  END
VAR
  GD1SpecialAnimationExternalObjectEventGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationExternalObjectEventGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationExternalObjectEventGDNodes__clinit(); RETURN GD1SpecialAnimationExternalObjectEventGDNodes__sv_instance END GD1SpecialAnimationExternalObjectEventGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalObjectEventGDNodes__clinit(); GD1SpecialAnimationExternalObjectEventGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationExternalObjectEventGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationExternalObjectEventGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationExternalObjectEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationExternalObjectEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationExternalObjectEventGDNodes__clinit;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes__initFields*(this: GD1SpecialAnimationExternalObjectEventGDNodes);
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
END GD1SpecialAnimationExternalObjectEventGDNodes__initFields;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationExternalObjectEventGDNodes__clinit()
        IF (GD1SpecialAnimationExternalObjectEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationExternalObjectEventGDNodes__sget_instance() := GD1SpecialAnimationExternalObjectEventGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationExternalObjectEventGDNodes(GD1SpecialAnimationExternalObjectEventGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes__init_0__p*(this: GD1SpecialAnimationExternalObjectEventGDNodes);
  VAR
    l_e: Object
    jres_N87927: JAny
    jexc_N87927: Object
    jtbrk_N87927: BOOLEAN
    jtcont_N87927: BOOLEAN
  PROCEDURE jtry_N87927();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N87927;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationExternalObjectEventGDNodes__initFields(this)
        jtbrk_N87927 := FALSE; jtcont_N87927 := FALSE; jres_N87927 := NIL
        PCALL(jres_N87927, jtry_N87927)
        IF jres_N87927 # NIL THEN
            jexc_N87927 := jr_excObj(jres_N87927)
            IF jisa_Exception(jexc_N87927) THEN
                l_e := jexc_N87927
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N87927)
            END
        END
END GD1SpecialAnimationExternalObjectEventGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationExternalObjectEventGDNodes
BEGIN
    GD1SpecialAnimationExternalObjectEventGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationExternalObjectEventGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationExternalObjectEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
