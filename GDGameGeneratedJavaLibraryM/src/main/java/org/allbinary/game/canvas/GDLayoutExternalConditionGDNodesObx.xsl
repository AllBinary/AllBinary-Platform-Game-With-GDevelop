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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalConditionGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalConditionGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_rectangleCollisionUtil*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_touchScreenFactory*: Object
    f_touchMotionGestureFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_gameTickTimeDelayHelper*: Object
    f_smallIntegerSingletonFactory*: Object
    f_groupLayerManagerListener*: Object
    f_gameGlobalsFactory*: Object
    f_gdNodes*: Object
    f_gdNodeStatsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
  END
VAR
  GD0SpecialAnimationExternalConditionGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationExternalConditionGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationExternalConditionGDNodes__clinit(); RETURN GD0SpecialAnimationExternalConditionGDNodes__sv_instance END GD0SpecialAnimationExternalConditionGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalConditionGDNodes__clinit(); GD0SpecialAnimationExternalConditionGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationExternalConditionGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationExternalConditionGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationExternalConditionGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationExternalConditionGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationExternalConditionGDNodes__clinit;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes__initFields*(this: GD0SpecialAnimationExternalConditionGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_touchScreenFactory := TouchScreenFactory__s_getInstance_0__h()
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_groupLayerManagerListener := GroupLayerManagerListener__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdNodes := jm_getOrCreateInstance_1__hI__cGDNodeUtil(GDNodeUtil__s_getInstance_0__h(), 0)
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
END GD0SpecialAnimationExternalConditionGDNodes__initFields;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationExternalConditionGDNodes__clinit()
        IF (GD0SpecialAnimationExternalConditionGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationExternalConditionGDNodes__sget_instance() := GD0SpecialAnimationExternalConditionGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationExternalConditionGDNodes(GD0SpecialAnimationExternalConditionGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationExternalConditionGDNodes__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes__init_0__p*(this: GD0SpecialAnimationExternalConditionGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_e: Object
    jres_N100705: JAny
    jexc_N100705: Object
    jtbrk_N100705: BOOLEAN
    jtcont_N100705: BOOLEAN
  PROCEDURE jtry_N100705();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N100705;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationExternalConditionGDNodes__initFields(this)
        jtbrk_N100705 := FALSE; jtcont_N100705 := FALSE; jres_N100705 := NIL
        PCALL(jres_N100705, jtry_N100705)
        IF jres_N100705 # NIL THEN
            jexc_N100705 := jr_excObj(jres_N100705)
            IF jisa_Exception(jexc_N100705) THEN
                l_e := jexc_N100705
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N100705)
            END
        END
END GD0SpecialAnimationExternalConditionGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationExternalConditionGDNodes
BEGIN
    GD0SpecialAnimationExternalConditionGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationExternalConditionGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationExternalConditionGDNodes__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalConditionGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalConditionGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_rectangleCollisionUtil*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_touchScreenFactory*: Object
    f_touchMotionGestureFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_gameTickTimeDelayHelper*: Object
    f_smallIntegerSingletonFactory*: Object
    f_groupLayerManagerListener*: Object
    f_gameGlobalsFactory*: Object
    f_gdNodes*: Object
    f_gdNodeStatsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
  END
VAR
  GD1SpecialAnimationExternalConditionGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationExternalConditionGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationExternalConditionGDNodes__clinit(); RETURN GD1SpecialAnimationExternalConditionGDNodes__sv_instance END GD1SpecialAnimationExternalConditionGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalConditionGDNodes__clinit(); GD1SpecialAnimationExternalConditionGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationExternalConditionGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationExternalConditionGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationExternalConditionGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationExternalConditionGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationExternalConditionGDNodes__clinit;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes__initFields*(this: GD1SpecialAnimationExternalConditionGDNodes);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_touchScreenFactory := TouchScreenFactory__s_getInstance_0__h()
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_groupLayerManagerListener := GroupLayerManagerListener__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdNodes := jm_getOrCreateInstance_1__hI__cGDNodeUtil(GDNodeUtil__s_getInstance_0__h(), 1)
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD1SpecialAnimationImageResources__s_getInstance_0__h()
END GD1SpecialAnimationExternalConditionGDNodes__initFields;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationExternalConditionGDNodes__clinit()
        IF (GD1SpecialAnimationExternalConditionGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationExternalConditionGDNodes__sget_instance() := GD1SpecialAnimationExternalConditionGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationExternalConditionGDNodes(GD1SpecialAnimationExternalConditionGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationExternalConditionGDNodes__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes__init_0__p*(this: GD1SpecialAnimationExternalConditionGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_e: Object
    jres_N99442: JAny
    jexc_N99442: Object
    jtbrk_N99442: BOOLEAN
    jtcont_N99442: BOOLEAN
  PROCEDURE jtry_N99442();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N99442;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationExternalConditionGDNodes__initFields(this)
        jtbrk_N99442 := FALSE; jtcont_N99442 := FALSE; jres_N99442 := NIL
        PCALL(jres_N99442, jtry_N99442)
        IF jres_N99442 # NIL THEN
            jexc_N99442 := jr_excObj(jres_N99442)
            IF jisa_Exception(jexc_N99442) THEN
                l_e := jexc_N99442
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99442)
            END
        END
END GD1SpecialAnimationExternalConditionGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationExternalConditionGDNodes
BEGIN
    GD1SpecialAnimationExternalConditionGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationExternalConditionGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationExternalConditionGDNodes__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
