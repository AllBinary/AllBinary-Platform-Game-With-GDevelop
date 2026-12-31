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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.action*)

(*jclass GD0ExternalAction0GDNodes extends Object*)
TYPE
  GD0ExternalAction0GDNodes* = POINTER TO RECORD (Object)
    f_stringUtil*: Object
    f_EMPTY_STRING*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_pointFactory*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameGlobalsFactory*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
    f_abeClientInformation*: Object
    f_scale*: REAL
    f_halfScale*: REAL
    f_scaleTouchButtons*: REAL
  END
VAR
  GD0ExternalAction0GDNodes__sinit: BOOLEAN
  GD0ExternalAction0GDNodes__sv_instance*: Object
PROCEDURE GD0ExternalAction0GDNodes__sget_instance*(): Object; BEGIN GD0ExternalAction0GDNodes__clinit(); RETURN GD0ExternalAction0GDNodes__sv_instance END GD0ExternalAction0GDNodes__sget_instance;
PROCEDURE GD0ExternalAction0GDNodes__sset_instance*(v: Object): Object; BEGIN GD0ExternalAction0GDNodes__clinit(); GD0ExternalAction0GDNodes__sv_instance := v; RETURN v END GD0ExternalAction0GDNodes__sset_instance;
PROCEDURE GD0ExternalAction0GDNodes__clinit*();
BEGIN
    IF GD0ExternalAction0GDNodes__sinit THEN RETURN END
    GD0ExternalAction0GDNodes__sinit := TRUE
    Object__clinit()
    GD0ExternalAction0GDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0ExternalAction0GDNodes__clinit;
PROCEDURE GD0ExternalAction0GDNodes__initFields*(this: GD0ExternalAction0GDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_EMPTY_STRING := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD0SpecialAnimationGDResources__s_getInstance_0__h()
    this.f_abeClientInformation := jcast_AbeClientInformationInterface(GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION())
    this.f_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
    this.f_halfScale := ((this.f_scale) / jr_d2f(jr_d(2.0S0)))
    this.f_scaleTouchButtons := 1.0S0
END GD0ExternalAction0GDNodes__initFields;
PROCEDURE GD0ExternalAction0GDNodes__init_0__p*(this: GD0ExternalAction0GDNodes);
BEGIN
    Object__init_0__h(this)
    GD0ExternalAction0GDNodes__initFields(this)
END GD0ExternalAction0GDNodes__init_0__p;
PROCEDURE GD0ExternalAction0GDNodes__new_0__p*(): Object;
  VAR this: GD0ExternalAction0GDNodes
BEGIN
    GD0ExternalAction0GDNodes__clinit()
    NEW(this)
    GD0ExternalAction0GDNodes__init_0__p(this)
    RETURN this
END GD0ExternalAction0GDNodes__new_0__p;
PROCEDURE GD0ExternalAction0GDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0ExternalAction0GDNodes__clinit()
        IF (GD0ExternalAction0GDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0ExternalAction0GDNodes__sget_instance() := GD0ExternalAction0GDNodes__new_0__h()
        END
        RETURN jcast_GD0ExternalAction0GDNodes(GD0ExternalAction0GDNodes__sget_instance())
    RETURN NIL
END GD0ExternalAction0GDNodes__s_getInstance_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.action*)

(*jclass GD0ExternalAction1GDNodes extends Object*)
TYPE
  GD0ExternalAction1GDNodes* = POINTER TO RECORD (Object)
    f_stringUtil*: Object
    f_EMPTY_STRING*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_pointFactory*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameGlobalsFactory*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
    f_abeClientInformation*: Object
    f_scale*: REAL
    f_halfScale*: REAL
    f_scaleTouchButtons*: REAL
  END
VAR
  GD0ExternalAction1GDNodes__sinit: BOOLEAN
  GD0ExternalAction1GDNodes__sv_instance*: Object
PROCEDURE GD0ExternalAction1GDNodes__sget_instance*(): Object; BEGIN GD0ExternalAction1GDNodes__clinit(); RETURN GD0ExternalAction1GDNodes__sv_instance END GD0ExternalAction1GDNodes__sget_instance;
PROCEDURE GD0ExternalAction1GDNodes__sset_instance*(v: Object): Object; BEGIN GD0ExternalAction1GDNodes__clinit(); GD0ExternalAction1GDNodes__sv_instance := v; RETURN v END GD0ExternalAction1GDNodes__sset_instance;
PROCEDURE GD0ExternalAction1GDNodes__clinit*();
BEGIN
    IF GD0ExternalAction1GDNodes__sinit THEN RETURN END
    GD0ExternalAction1GDNodes__sinit := TRUE
    Object__clinit()
    GD0ExternalAction1GDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0ExternalAction1GDNodes__clinit;
PROCEDURE GD0ExternalAction1GDNodes__initFields*(this: GD0ExternalAction1GDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_EMPTY_STRING := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD0SpecialAnimationGDResources__s_getInstance_0__h()
    this.f_abeClientInformation := jcast_AbeClientInformationInterface(GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION())
    this.f_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
    this.f_halfScale := ((this.f_scale) / jr_d2f(jr_d(2.0S0)))
    this.f_scaleTouchButtons := 1.0S0
END GD0ExternalAction1GDNodes__initFields;
PROCEDURE GD0ExternalAction1GDNodes__init_0__p*(this: GD0ExternalAction1GDNodes);
BEGIN
    Object__init_0__h(this)
    GD0ExternalAction1GDNodes__initFields(this)
END GD0ExternalAction1GDNodes__init_0__p;
PROCEDURE GD0ExternalAction1GDNodes__new_0__p*(): Object;
  VAR this: GD0ExternalAction1GDNodes
BEGIN
    GD0ExternalAction1GDNodes__clinit()
    NEW(this)
    GD0ExternalAction1GDNodes__init_0__p(this)
    RETURN this
END GD0ExternalAction1GDNodes__new_0__p;
PROCEDURE GD0ExternalAction1GDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0ExternalAction1GDNodes__clinit()
        IF (GD0ExternalAction1GDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0ExternalAction1GDNodes__sget_instance() := GD0ExternalAction1GDNodes__new_0__h()
        END
        RETURN jcast_GD0ExternalAction1GDNodes(GD0ExternalAction1GDNodes__sget_instance())
    RETURN NIL
END GD0ExternalAction1GDNodes__s_getInstance_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.action*)

(*jclass GD1ExternalAction0GDNodes extends Object*)
TYPE
  GD1ExternalAction0GDNodes* = POINTER TO RECORD (Object)
    f_stringUtil*: Object
    f_EMPTY_STRING*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_pointFactory*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameGlobalsFactory*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
    f_abeClientInformation*: Object
    f_scale*: REAL
    f_halfScale*: REAL
    f_scaleTouchButtons*: REAL
  END
VAR
  GD1ExternalAction0GDNodes__sinit: BOOLEAN
  GD1ExternalAction0GDNodes__sv_instance*: Object
PROCEDURE GD1ExternalAction0GDNodes__sget_instance*(): Object; BEGIN GD1ExternalAction0GDNodes__clinit(); RETURN GD1ExternalAction0GDNodes__sv_instance END GD1ExternalAction0GDNodes__sget_instance;
PROCEDURE GD1ExternalAction0GDNodes__sset_instance*(v: Object): Object; BEGIN GD1ExternalAction0GDNodes__clinit(); GD1ExternalAction0GDNodes__sv_instance := v; RETURN v END GD1ExternalAction0GDNodes__sset_instance;
PROCEDURE GD1ExternalAction0GDNodes__clinit*();
BEGIN
    IF GD1ExternalAction0GDNodes__sinit THEN RETURN END
    GD1ExternalAction0GDNodes__sinit := TRUE
    Object__clinit()
    GD1ExternalAction0GDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1ExternalAction0GDNodes__clinit;
PROCEDURE GD1ExternalAction0GDNodes__initFields*(this: GD1ExternalAction0GDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_EMPTY_STRING := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD1SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD1SpecialAnimationGDResources__s_getInstance_0__h()
    this.f_abeClientInformation := jcast_AbeClientInformationInterface(GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION())
    this.f_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
    this.f_halfScale := ((this.f_scale) / jr_d2f(jr_d(2.0S0)))
    this.f_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
END GD1ExternalAction0GDNodes__initFields;
PROCEDURE GD1ExternalAction0GDNodes__init_0__p*(this: GD1ExternalAction0GDNodes);
BEGIN
    Object__init_0__h(this)
    GD1ExternalAction0GDNodes__initFields(this)
END GD1ExternalAction0GDNodes__init_0__p;
PROCEDURE GD1ExternalAction0GDNodes__new_0__p*(): Object;
  VAR this: GD1ExternalAction0GDNodes
BEGIN
    GD1ExternalAction0GDNodes__clinit()
    NEW(this)
    GD1ExternalAction0GDNodes__init_0__p(this)
    RETURN this
END GD1ExternalAction0GDNodes__new_0__p;
PROCEDURE GD1ExternalAction0GDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1ExternalAction0GDNodes__clinit()
        IF (GD1ExternalAction0GDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1ExternalAction0GDNodes__sget_instance() := GD1ExternalAction0GDNodes__new_0__h()
        END
        RETURN jcast_GD1ExternalAction0GDNodes(GD1ExternalAction0GDNodes__sget_instance())
    RETURN NIL
END GD1ExternalAction0GDNodes__s_getInstance_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.action*)

(*jclass GD1ExternalAction1GDNodes extends Object*)
TYPE
  GD1ExternalAction1GDNodes* = POINTER TO RECORD (Object)
    f_stringUtil*: Object
    f_EMPTY_STRING*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_pointFactory*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameGlobalsFactory*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
    f_abeClientInformation*: Object
    f_scale*: REAL
    f_halfScale*: REAL
    f_scaleTouchButtons*: REAL
  END
VAR
  GD1ExternalAction1GDNodes__sinit: BOOLEAN
  GD1ExternalAction1GDNodes__sv_instance*: Object
PROCEDURE GD1ExternalAction1GDNodes__sget_instance*(): Object; BEGIN GD1ExternalAction1GDNodes__clinit(); RETURN GD1ExternalAction1GDNodes__sv_instance END GD1ExternalAction1GDNodes__sget_instance;
PROCEDURE GD1ExternalAction1GDNodes__sset_instance*(v: Object): Object; BEGIN GD1ExternalAction1GDNodes__clinit(); GD1ExternalAction1GDNodes__sv_instance := v; RETURN v END GD1ExternalAction1GDNodes__sset_instance;
PROCEDURE GD1ExternalAction1GDNodes__clinit*();
BEGIN
    IF GD1ExternalAction1GDNodes__sinit THEN RETURN END
    GD1ExternalAction1GDNodes__sinit := TRUE
    Object__clinit()
    GD1ExternalAction1GDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1ExternalAction1GDNodes__clinit;
PROCEDURE GD1ExternalAction1GDNodes__initFields*(this: GD1ExternalAction1GDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_EMPTY_STRING := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD1SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD1SpecialAnimationGDResources__s_getInstance_0__h()
    this.f_abeClientInformation := jcast_AbeClientInformationInterface(GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION())
    this.f_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
    this.f_halfScale := ((this.f_scale) / jr_d2f(jr_d(2.0S0)))
    this.f_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
END GD1ExternalAction1GDNodes__initFields;
PROCEDURE GD1ExternalAction1GDNodes__init_0__p*(this: GD1ExternalAction1GDNodes);
BEGIN
    Object__init_0__h(this)
    GD1ExternalAction1GDNodes__initFields(this)
END GD1ExternalAction1GDNodes__init_0__p;
PROCEDURE GD1ExternalAction1GDNodes__new_0__p*(): Object;
  VAR this: GD1ExternalAction1GDNodes
BEGIN
    GD1ExternalAction1GDNodes__clinit()
    NEW(this)
    GD1ExternalAction1GDNodes__init_0__p(this)
    RETURN this
END GD1ExternalAction1GDNodes__new_0__p;
PROCEDURE GD1ExternalAction1GDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1ExternalAction1GDNodes__clinit()
        IF (GD1ExternalAction1GDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1ExternalAction1GDNodes__sget_instance() := GD1ExternalAction1GDNodes__new_0__h()
        END
        RETURN jcast_GD1ExternalAction1GDNodes(GD1ExternalAction1GDNodes__sget_instance())
    RETURN NIL
END GD1ExternalAction1GDNodes__s_getInstance_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
