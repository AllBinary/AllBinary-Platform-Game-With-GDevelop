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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationObjectEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationObjectEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_objectStrings*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
  END
VAR
  GD0SpecialAnimationObjectEventGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationObjectEventGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationObjectEventGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationObjectEventGDNodes__clinit(); RETURN GD0SpecialAnimationObjectEventGDNodes__sv_instance END GD0SpecialAnimationObjectEventGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationObjectEventGDNodes__clinit(); GD0SpecialAnimationObjectEventGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationObjectEventGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationObjectEventGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationObjectEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationObjectEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationObjectEventGDNodes__clinit;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes__initFields*(this: GD0SpecialAnimationObjectEventGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD0SpecialAnimationObjectEventGDNodes__initFields;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationObjectEventGDNodes__clinit()
        IF (GD0SpecialAnimationObjectEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationObjectEventGDNodes__sget_instance() := GD0SpecialAnimationObjectEventGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationObjectEventGDNodes(GD0SpecialAnimationObjectEventGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationObjectEventGDNodes__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes__init_0__p*(this: GD0SpecialAnimationObjectEventGDNodes);
  VAR
    l_e: Object
    jres_N95547: JAny
    jexc_N95547: Object
    jtbrk_N95547: BOOLEAN
    jtcont_N95547: BOOLEAN
  PROCEDURE jtry_N95547();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N95547;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationObjectEventGDNodes__initFields(this)
        jtbrk_N95547 := FALSE; jtcont_N95547 := FALSE; jres_N95547 := NIL
        PCALL(jres_N95547, jtry_N95547)
        IF jres_N95547 # NIL THEN
            jexc_N95547 := jr_excObj(jres_N95547)
            IF jisa_Exception(jexc_N95547) THEN
                l_e := jexc_N95547
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N95547)
            END
        END
END GD0SpecialAnimationObjectEventGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationObjectEventGDNodes
BEGIN
    GD0SpecialAnimationObjectEventGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationObjectEventGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationObjectEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationObjectEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationObjectEventGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_objectStrings*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
  END
VAR
  GD1SpecialAnimationObjectEventGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationObjectEventGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationObjectEventGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationObjectEventGDNodes__clinit(); RETURN GD1SpecialAnimationObjectEventGDNodes__sv_instance END GD1SpecialAnimationObjectEventGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationObjectEventGDNodes__clinit(); GD1SpecialAnimationObjectEventGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationObjectEventGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationObjectEventGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationObjectEventGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationObjectEventGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationObjectEventGDNodes__clinit;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes__initFields*(this: GD1SpecialAnimationObjectEventGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
END GD1SpecialAnimationObjectEventGDNodes__initFields;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationObjectEventGDNodes__clinit()
        IF (GD1SpecialAnimationObjectEventGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationObjectEventGDNodes__sget_instance() := GD1SpecialAnimationObjectEventGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationObjectEventGDNodes(GD1SpecialAnimationObjectEventGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationObjectEventGDNodes__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes__init_0__p*(this: GD1SpecialAnimationObjectEventGDNodes);
  VAR
    l_e: Object
    jres_N94858: JAny
    jexc_N94858: Object
    jtbrk_N94858: BOOLEAN
    jtcont_N94858: BOOLEAN
  PROCEDURE jtry_N94858();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N94858;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationObjectEventGDNodes__initFields(this)
        jtbrk_N94858 := FALSE; jtcont_N94858 := FALSE; jres_N94858 := NIL
        PCALL(jres_N94858, jtry_N94858)
        IF jres_N94858 # NIL THEN
            jexc_N94858 := jr_excObj(jres_N94858)
            IF jisa_Exception(jexc_N94858) THEN
                l_e := jexc_N94858
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N94858)
            END
        END
END GD1SpecialAnimationObjectEventGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationObjectEventGDNodes
BEGIN
    GD1SpecialAnimationObjectEventGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationObjectEventGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationObjectEventGDNodes__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
